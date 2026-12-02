#!/bin/bash
# Idle Low Power Mode, for an always-on desktop Mac (written for the Mac Studio).
#
# Keeps the Mac awake but switches macOS Low Power Mode on after the keyboard and
# mouse have been idle for IDLE_MINUTES, and off again as soon as there is input.
# Low Power Mode only slows the CPU/GPU; Thunderbolt/USB devices stay powered,
# unlike system sleep, which drops PCIe enclosures and caused NVMe faults here.
# Also turns Power Nap off, so dark wakes can't start if sleep is re-enabled.
#
# Not part of osx.sh on purpose: only for machines that should never sleep.
#
#   setup/idle_low_power.sh              install (or update) and start it
#   setup/idle_low_power.sh --uninstall  remove it and turn Low Power Mode off
#   IDLE_MINUTES=30 setup/idle_low_power.sh   use another idle threshold
#
# Log: log show --predicate 'senderImagePath CONTAINS "logger"' | grep idle-low-power
set -euo pipefail

LABEL=com.cycomachead.idle-low-power
BIN=/usr/local/libexec/idle-low-power
PLIST=/Library/LaunchDaemons/$LABEL.plist
IDLE_MINUTES=${IDLE_MINUTES:-20}

if [[ ${1:-} == --uninstall ]]; then
    sudo launchctl bootout system "$PLIST" 2>/dev/null || true
    sudo rm -f "$PLIST" "$BIN" /var/run/idle-low-power.on
    sudo pmset -a lowpowermode 0
    echo "Removed $LABEL; Low Power Mode off."
    exit 0
fi

if ! pmset -g cap | grep -qw lowpowermode; then
    echo "This Mac has no Low Power Mode (pmset lowpowermode); nothing to do." >&2
    exit 1
fi

sudo mkdir -p "$(dirname "$BIN")"
sudo tee "$BIN" > /dev/null <<EOF
#!/bin/bash
# Installed by dotfiles setup/idle_low_power.sh. Runs every minute as root.
IDLE_SECONDS=$((IDLE_MINUTES * 60))
MARK=/var/run/idle-low-power.on   # exists only while this job turned Low Power Mode on
idle=\$(( \$(ioreg -c IOHIDSystem -d 4 | awk '/HIDIdleTime/ {print \$NF; exit}') / 1000000000 ))
mode=\$(pmset -g | awk '/lowpowermode/ {print \$2}')
if (( idle >= IDLE_SECONDS )) && [[ \$mode == 0 ]]; then
    pmset -a lowpowermode 1 && touch "\$MARK" && logger -t idle-low-power "idle \${idle}s: Low Power Mode on"
elif (( idle < 60 )) && [[ \$mode == 1 && -e \$MARK ]]; then
    pmset -a lowpowermode 0 && rm -f "\$MARK" && logger -t idle-low-power "input: Low Power Mode off"
fi
# If Low Power Mode was turned on by hand (no mark), leave it alone.
EOF
sudo chmod 755 "$BIN"
sudo chown root:wheel "$BIN"

sudo tee "$PLIST" > /dev/null <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>Label</key><string>$LABEL</string>
    <key>ProgramArguments</key><array><string>$BIN</string></array>
    <key>StartInterval</key><integer>60</integer>
    <key>RunAtLoad</key><true/>
</dict>
</plist>
EOF
sudo chmod 644 "$PLIST"
sudo chown root:wheel "$PLIST"

sudo launchctl bootout system "$PLIST" 2>/dev/null || true
sudo launchctl bootstrap system "$PLIST"

# Never sleep the system (also in osx.sh), and no Power Nap dark wakes.
sudo pmset -a sleep 0
sudo pmset -a powernap 0

echo "Installed $LABEL: Low Power Mode after $IDLE_MINUTES idle minutes, off on input."
pmset -g | grep -E ' sleep|powernap|lowpowermode'
