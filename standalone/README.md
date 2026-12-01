# Paper Exposure Lab: standalone page (Apollo)

This is a single self-contained HTML file with no PHP, database or build step, and the fonts are embedded. Any web server can run it, and so can a browser opening the file from disk.

```
standalone/
├── index.html                       ← the whole app
├── apache/paper-exposure-lab.conf   ← only used by install.sh --alias
├── install.sh
└── README.md
```

## Option A: SFTP with Transmit (quickest)

1. Create `/var/www/html/paper-exposure-lab/`.
2. Upload `index.html` into it.
3. Open `http://apollo.internal/paper-exposure-lab/`.

You don't need to change Apache. To update, upload a new `index.html` over the old one.

To match your other sites, set the folder to your user with web-server group access:

```bash
sudo mkdir -p /var/www/html/paper-exposure-lab
sudo chown nick:www-data /var/www/html/paper-exposure-lab
sudo chmod 2775 /var/www/html/paper-exposure-lab
```

## Option B: install script (SSH)

```bash
scp -r standalone nick@apollo.internal:~/paper-exposure-lab
ssh nick@apollo.internal
cd ~/paper-exposure-lab
sudo ./install.sh            # → /var/www/html/paper-exposure-lab, http://apollo.internal/paper-exposure-lab/
# or
sudo ./install.sh --alias    # → /opt/paper-exposure-lab + Apache alias, http://apollo.internal/paper-lab/
```

The script sets the owner to `nick:www-data` (whoever ran `sudo`), with folders at mode `2775` and files at `664`. Later SFTP updates from Transmit therefore keep working without sudo. The `--alias` option enables `conf-available/paper-exposure-lab.conf`, runs `apache2ctl configtest` and reloads Apache.

## Using it on your phone in the darkroom

- Open it once on the phone and use **Add to Home Screen**. It loads from Apollo with no internet needed.
- Wake lock (which keeps the screen on while a timer runs) only works on HTTPS pages or `localhost`. Over plain `http://apollo.internal` the phone may dim mid-step. Either set your auto-lock to a longer time, or serve the folder over HTTPS with the mkcert certificate you already use on homebridge.
- Your settings live in each browser's `localStorage`, per device.

## Uninstall

```bash
sudo rm -rf /var/www/html/paper-exposure-lab
# alias install:
sudo a2disconf paper-exposure-lab && sudo rm /etc/apache2/conf-available/paper-exposure-lab.conf \
  && sudo rm -rf /opt/paper-exposure-lab && sudo systemctl reload apache2
```
