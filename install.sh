#!/usr/bin/env bash
set -euo pipefail

data_dir=${XDG_DATA_HOME:-$HOME/.local/share}
config_dir=${XDG_CONFIG_HOME:-$HOME/.config}
app_dir="$data_dir/kseek"
config="$config_dir/kseek/kseek.conf"
service="$data_dir/dbus-1/services/org.kde.krunner.kseek.service"
asset=kseek-1.3.0-1.fc44.x86_64.rpm
checksum=5c0327c1b9a35574589bc5598ffc4094e69374dcc13ef2248cfdb4a6cf202285

[[ "$(uname -m)" == x86_64 ]] || { printf '%s\n' 'This installer uses the upstream x86_64 Fedora package.' >&2; exit 1; }
command -v fd >/dev/null
command -v fzf >/dev/null
scratch=$(mktemp -d)
trap '/usr/bin/python3 -c "import shutil, sys; shutil.rmtree(sys.argv[1])" "$scratch"' EXIT
curl -fLsS --retry 2 "https://github.com/Vidhan31/kseek/releases/download/v1.3.0/$asset" -o "$scratch/$asset"
(cd "$scratch" && printf '%s  %s\n' "$checksum" "$asset" | sha256sum -c -)
(cd "$scratch" && rpm2cpio "$asset" | cpio --extract --make-directories --quiet)
"$scratch/usr/bin/kseek" --version

install -Dm755 "$scratch/usr/bin/kseek" "$app_dir/kseek"
install -Dm644 "$scratch/usr/share/licenses/kseek/LICENSE" "$app_dir/LICENSE"
install -Dm644 "$scratch/usr/share/krunner/dbusplugins/plasma-runner-kseek.desktop" \
    "$data_dir/krunner/dbusplugins/plasma-runner-kseek.desktop"
install -d "$(dirname -- "$config")" "$(dirname -- "$service")"
if [[ ! -e "$config" ]]; then
    printf '[General]\nroot = %s/Projects\nfd_args = --no-require-git --exclude .git --exclude node_modules --exclude .venv --exclude uv-cache\n' \
        "$HOME" > "$config"
fi
printf '[D-BUS Service]\nName=org.kde.krunner.kseek\nExec="%s/kseek" --config "%s"\n' "$app_dir" "$config" > "$service"

if [[ "${1:-}" != --no-reload ]]; then
    busctl --user call org.freedesktop.DBus /org/freedesktop/DBus org.freedesktop.DBus ReloadConfig
    systemctl --user restart plasma-krunner.service
fi
