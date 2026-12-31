#!/bin/sh
# Records docs/demo.gif and docs/screenshot.png with invented data, in a container.
# Needs Docker. Uses the latest release, or a Linux build named in APP: APP=./blood-dash ./record.sh
set -eu
app="${APP:-}"
[ -z "$app" ] || app="$(cd "$(dirname "$app")" && pwd)/$(basename "$app")"
cd "$(dirname "$0")"
docker run --rm ${app:+-v "$app:/app:ro"} -v "$PWD:/demo:ro" -v "$PWD/..:/out" --entrypoint bash ghcr.io/charmbracelet/vhs -c '
  set -e
  (apt-get update -qq && apt-get install -y -qq curl git procps sqlite3) >/dev/null 2>&1
  if [ -f /app ]; then install -m 755 /app /usr/local/bin/blood-dash
  else curl -fsSL https://raw.githubusercontent.com/iraosandeep/blood-dash/main/install.sh | INSTALL_DIR=/usr/local/bin sh; fi
  bash /demo/setup.sh
  cd /tmp && vhs /demo/demo.tape
  cp demo.gif screenshot*.png /out/'
