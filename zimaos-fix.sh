#!/bin/sh

counter=0
notes=0
temp_file=$(mktemp)
tmpRoot="/tmp/root"
mkdir -p "$tmpRoot"
rootfs=$(mount | grep ' / ' | cut -d ' ' -f 1)
p8=$(mount | grep ' /DATA ' | cut -d ' ' -f 1)

mount "$rootfs" /tmp/root > /dev/null 2>&1

find /mnt/overlay/etc/ -type f -exec sh -c 'for f; do [ ! -s "$f" ] && echo "$f"; done' sh {} + > "$temp_file"

while IFS= read -r file; do
    rm "$file"
    new_file=$(echo "$file" | sed 's/\/mnt\/overlay/\/tmp\/root/')
    [ -f "$new_file" ] && cp -f "$new_file" "$file"
    counter=$((counter + 1))
    echo "Fixed file: $file"
done < "$temp_file"

rm "$temp_file"
umount "$tmpRoot"

if [ -n "$p8" ]; then
    p8_size=$(df -BG | grep "$p8" | awk '{print $2}')
    p8_size=${p8_size%G}
    if [ "$p8_size" -lt 2 ]; then
        echo "Expanding..."
        resize2fs "$p8"
        echo "Partition 8 expanded."
    fi
fi

# Fix https://github.com/IceWhaleTech/ZimaOS/issues/673
# Stock /etc/docker/daemon.json is an empty object: container logs grow
# without limit on the system disk and a daemon restart kills all
# containers. Only overwrite the stock (empty) config; if the user already
# customized it, ask them to merge manually.
daemon_json="/etc/docker/daemon.json"
if [ -f "$daemon_json" ] && ! grep -q 'max-size' "$daemon_json"; then
    if ! grep -q '".*"[[:space:]]*:' "$daemon_json"; then
        cat > "$daemon_json" <<'EOF'
{
  "log-driver": "json-file",
  "log-opts": {
    "max-size": "10m",
    "max-file": "3"
  },
  "live-restore": true
}
EOF
        counter=$((counter + 1))
        echo "Fixed file: $daemon_json (docker log rotation + live-restore)"
    else
        notes=$((notes + 1))
        echo "Note: $daemon_json has custom settings; please merge \"log-opts\" and \"live-restore\" manually."
    fi
fi

# Fix https://github.com/IceWhaleTech/ZimaOS/issues/674
# /DATA/.bashrc aliases 'stat' to an uptime/memory printout, shadowing the
# coreutils stat(1) in every interactive root shell. Rename it to 'zstat'.
bashrc="/DATA/.bashrc"
if [ -f "$bashrc" ] && grep -q "^alias stat=" "$bashrc"; then
    sed -i 's/^alias stat=/alias zstat=/' "$bashrc"
    counter=$((counter + 1))
    echo "Fixed file: $bashrc (renamed 'stat' alias to 'zstat')"
fi

if [ $counter -gt 0 ]; then
    echo "Done! Please reboot your device."
    exit 0
elif [ $notes -gt 0 ]; then
    echo "No automatic fixes applied, but please review the notes above."
    exit 0
else
    echo "Nothing to fix. If the problem persists please contact support."
    exit 1
fi
