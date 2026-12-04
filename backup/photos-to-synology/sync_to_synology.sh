#!/bin/bash
# Sync photo masters and the Lightroom catalog to the Synology NAS.
#
#   sync_to_synology.sh            dry run: shows what would be copied, changes nothing
#   sync_to_synology.sh --run      copy for real
#
# What goes where: sync_jobs.conf. Skipped caches: sync_excludes.txt.
# Logs: ~/Library/Logs/photos-to-synology/. Nightly run: com.michael.photo-sync.plist.
# Uses Homebrew rsync 3 when installed: macOS openrsync managed ~1 photo every 3 s to the NAS.
#
# Safety rules:
#   * Never deletes anything on the NAS (no --delete).
#   * If a NAS file would be overwritten (changed locally), the old NAS version is first
#     moved to /Volumes/photo/_sync_safetynet/<date>/... (rsync --backup-dir).
#   * Never modifies the source drives.
#   * The Lightroom catalog is copied only while Lightroom is closed. Otherwise only its
#     Backups/ folder is copied and the catalog is skipped with a warning.
#   * Refuses to run if the NAS share is not mounted (so it can't fill the local disk
#     by writing into an empty /Volumes/photo mount point).
set -u
HERE="$(cd "$(dirname "$0")" && pwd)"
CONF="${CONF:-$HERE/sync_jobs.conf}"
EXCLUDES="$HERE/sync_excludes.txt"
LOGDIR="${LOGDIR:-$HOME/Library/Logs/photos-to-synology}"; mkdir -p "$LOGDIR"   # logs stay out of the repo
NAS=/Volumes/photo
STAMP=$(date +%Y-%m-%d_%H%M%S)
LOG="$LOGDIR/sync_$STAMP.log"
LOCK="$LOGDIR/.sync.lock"
RSYNC=${RSYNC:-$(command -v /opt/homebrew/bin/rsync || command -v /usr/local/bin/rsync || command -v rsync)}

MODE=dry
[ "${1:-}" = "--run" ] && MODE=run

log() { echo "$(date '+%F %T') $*" | tee -a "$LOG"; }

# --- preflight --------------------------------------------------------------
if ! mount | grep -q " on $NAS (smbfs"; then
  log "ABORT: $NAS is not mounted as an SMB share."; exit 2
fi
if ! mkdir "$LOCK" 2>/dev/null; then
  log "ABORT: another sync is running ($LOCK exists)."; exit 3
fi
trap 'rmdir "$LOCK"' EXIT

LR_OPEN=0
pgrep -qf "Adobe Lightroom Classic" && LR_OPEN=1

FLAGS=(-rlt --itemize-changes --stats --partial --exclude-from="$EXCLUDES"
       --backup --backup-dir="$NAS/_sync_safetynet/$STAMP")
# SMB shares don't keep Unix owners/permissions; -rlt (recursive, links, times) avoids
# endless "permission changed" churn. Times are compared with 2 s tolerance for SMB.
FLAGS+=(--modify-window=2)
[ "$MODE" = dry ] && FLAGS+=(--dry-run)

log "=== sync to Synology ($MODE) using $RSYNC; Lightroom open=$LR_OPEN"
status=0; new=0; changed=0; bytes_new=0
# sync_jobs.conf: one job per line:  SOURCE|DEST|options   (lines starting with # ignored)
while IFS='|' read -r SRC DST OPT; do
  [[ -z "$SRC" || "$SRC" == \#* ]] && continue
  if [ ! -d "$SRC" ]; then log "SKIP (source not mounted): $SRC"; continue; fi
  extra=()
  if [[ "$OPT" == *catalog* ]]; then
    if [ $LR_OPEN = 1 ]; then
      log "WARN: Lightroom is open; skipping catalog files, copying only Backups/"
      extra+=(--exclude="*.lrcat" --exclude="*.lrcat-wal" --exclude="*.lrcat-shm" --exclude="*.lrcat-data/")
    fi
  fi
  log "--- $SRC  ->  $DST"
  JOBLOG=$(mktemp -t photosync)
  "$RSYNC" "${FLAGS[@]}" ${extra[@]+"${extra[@]}"} "$SRC/" "$DST/" >"$JOBLOG" 2>&1
  rc=$?; cat "$JOBLOG" >> "$LOG"; [ $rc -ne 0 ] && { log "rsync exit $rc for $SRC"; status=$rc; }
  # count transfers from rsync's itemized output: ">f+++++++++" is a new file;
  # any other ">f" line replaced a NAS file (its old version is in the safety net).
  jn=0; jc=0
  while IFS= read -r line; do
    if [[ "$line" == ">f+++++++++ "* ]]; then jn=$((jn+1))
    else jc=$((jc+1)); echo "CHANGED $DST/${line#* }" >> "$LOG.changed"; fi
  done < <(grep '^>f' "$JOBLOG")
  rm -f "$JOBLOG"; new=$((new+jn)); changed=$((changed+jc))
  log "    $jn new, $jc changed"
done < "$CONF"

log "=== done ($MODE): new files $new, changed files $changed (changed: old NAS versions kept in _sync_safetynet/$STAMP; list in $(basename "$LOG").changed), status $status"
exit $status
