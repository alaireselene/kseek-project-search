#!/usr/bin/env bash
set -euo pipefail

data_dir=${XDG_DATA_HOME:-$HOME/.local/share}
for file in "$data_dir/kseek/kseek" "$data_dir/kseek/LICENSE" \
    "$data_dir/krunner/dbusplugins/plasma-runner-kseek.desktop" \
    "$data_dir/dbus-1/services/org.kde.krunner.kseek.service"; do
    if [[ -f "$file" ]]; then rm -- "$file"; fi
done

if [[ "${1:-}" != --no-reload ]]; then
    busctl --user call org.freedesktop.DBus /org/freedesktop/DBus org.freedesktop.DBus ReloadConfig
    systemctl --user restart plasma-krunner.service
fi
