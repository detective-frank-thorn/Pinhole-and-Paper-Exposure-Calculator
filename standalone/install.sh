#!/usr/bin/env bash
# Install Paper Exposure Lab on Apollo (Debian + Apache).
#
#   sudo ./install.sh              -> /var/www/html/paper-exposure-lab  (no Apache config needed)
#   sudo ./install.sh --alias      -> /opt/paper-exposure-lab + Apache alias at /paper-lab
#
# Ownership follows Apollo's convention: <you>:www-data, folders 2775, files 664,
# so later SFTP uploads as your own user keep working without sudo.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"

if [[ $EUID -ne 0 ]]; then echo "Run with sudo: sudo $0 $*"; exit 1; fi
command -v apache2ctl >/dev/null || { echo "Apache (apache2) not found."; exit 1; }
OWNER="${SUDO_USER:-root}"

if [[ "${1:-}" == "--alias" ]]; then
  DEST=/opt/paper-exposure-lab
  install -d "$DEST"
  install -m 664 "$HERE/index.html" "$DEST/index.html"
  install -m 644 "$HERE/apache/paper-exposure-lab.conf" /etc/apache2/conf-available/paper-exposure-lab.conf
  a2enconf -q paper-exposure-lab
  apache2ctl configtest
  systemctl reload apache2
  URLPATH="/paper-lab/"
else
  DEST=/var/www/html/paper-exposure-lab
  install -d "$DEST"
  install -m 664 "$HERE/index.html" "$DEST/index.html"
  URLPATH="/paper-exposure-lab/"
fi

chown -R "$OWNER":www-data "$DEST"
chmod 2775 "$DEST"
echo "Installed to $DEST (owner $OWNER:www-data)"
echo "Open: http://apollo.internal${URLPATH}"
