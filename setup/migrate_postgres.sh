#!/usr/bin/env bash
# Move the databases from an old Mac's Homebrew Postgres data folder into
# this Mac's Homebrew Postgres, via dumps (safe across Intel -> Apple silicon).
#
#   setup/migrate_postgres.sh "/Volumes/Old HD - Data/usr/local/var/postgresql@16"
#
# 1. Copies the old data folder to a temp dir (the original is never touched)
#    and starts it, privately, with this Mac's binaries of the same version.
# 2. Lists its databases, then dumps the roles and every database to
#    ~/dev/postgres-dumps/<date>/ (kept afterwards as a backup).
# 3. Starts this Mac's server and restores each database that doesn't exist
#    here yet. Databases already here are skipped, never overwritten.

set -euo pipefail

OLD_DATA="${1:?usage: $0 /path/to/old/postgres/data}"
[ -f "$OLD_DATA/PG_VERSION" ] || { echo "Not a Postgres data folder: $OLD_DATA" >&2; exit 1; }
VERSION="$(cat "$OLD_DATA/PG_VERSION")"

PREFIX="$(brew --prefix "postgresql@$VERSION" 2>/dev/null)" || true
if [ ! -x "$PREFIX/bin/pg_ctl" ]; then
    echo "Needs postgresql@$VERSION to read the old data: brew install postgresql@$VERSION" >&2
    exit 1
fi
BIN="$PREFIX/bin"

DUMPS="$HOME/dev/postgres-dumps/$(date +%Y-%m-%d)"
WORK="$(mktemp -d)"
PORT=5499
OLD=(-h "$WORK" -p "$PORT" -U "$(whoami)")

say() { printf '\n==> %s\n' "$*"; }

cleanup() {
    "$BIN/pg_ctl" -D "$WORK/data" -m fast stop >/dev/null 2>&1 || true
    rm -rf "$WORK"
}
trap cleanup EXIT

say "Copying $OLD_DATA (read-only use of the original)"
rsync -a "$OLD_DATA/" "$WORK/data/"
# The old Mac may have shut down with the server running.
rm -f "$WORK/data/postmaster.pid"

say "Starting the old cluster privately (socket only, port $PORT)"
"$BIN/pg_ctl" -D "$WORK/data" -l "$WORK/server.log" -w \
    -o "-p $PORT -k $WORK -c listen_addresses=''" start >/dev/null ||
    { cat "$WORK/server.log" >&2; exit 1; }

DBS=()
while IFS= read -r db; do DBS+=("$db"); done < <(
    "$BIN/psql" -X "${OLD[@]}" -d postgres -Atc \
        "select datname from pg_database where not datistemplate and datname <> 'postgres' order by 1")

say "Databases on the old Mac"
"$BIN/psql" -X "${OLD[@]}" -d postgres -c "
    select datname as database, pg_get_userbyid(datdba) as owner,
           pg_size_pretty(pg_database_size(datname)) as size
    from pg_database where not datistemplate order by pg_database_size(datname) desc"

say "Dumping roles and ${#DBS[@]} databases to $DUMPS"
mkdir -p "$DUMPS"
"$BIN/pg_dumpall" "${OLD[@]}" --globals-only > "$DUMPS/globals.sql"
for db in ${DBS[@]+"${DBS[@]}"}; do
    "$BIN/pg_dump" "${OLD[@]}" -Fc -f "$DUMPS/$db.dump" "$db"
    echo "  $db"
done

"$BIN/pg_ctl" -D "$WORK/data" -m fast stop >/dev/null

say "Starting this Mac's postgresql@$VERSION"
brew services start "postgresql@$VERSION" >/dev/null
for _ in $(seq 30); do "$BIN/pg_isready" -q && break; sleep 1; done
"$BIN/pg_isready" -q || { echo "postgresql@$VERSION didn't start" >&2; exit 1; }

say "Restoring"
# Roles that already exist here just report an error and are kept as they are.
"$BIN/psql" -X -d postgres -q -f "$DUMPS/globals.sql" 2>&1 | grep -v 'already exists' || true
for db in ${DBS[@]+"${DBS[@]}"}; do
    if "$BIN/psql" -X -d postgres -Atc "select 1 from pg_database where datname = '$db'" | grep -q 1; then
        echo "  $db: already exists here, skipped"
        continue
    fi
    "$BIN/createdb" "$db"
    # --no-owner would hide real owner mistakes; roles came over above.
    if "$BIN/pg_restore" -d "$db" --exit-on-error "$DUMPS/$db.dump" 2> "$DUMPS/$db.restore.log"; then
        echo "  $db: restored"
        rm -f "$DUMPS/$db.restore.log"
    else
        echo "  $db: restore FAILED, see $DUMPS/$db.restore.log" >&2
    fi
done

say "Databases here now"
"$BIN/psql" -X -d postgres -c "
    select datname as database, pg_size_pretty(pg_database_size(datname)) as size
    from pg_database where not datistemplate order by 1"
echo "Dumps kept in $DUMPS"
