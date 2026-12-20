set -e
cd ~/public_html/media
mkdir -p ~/backups/video-2026-12-19
cp -p eds-intro.mp4 eds-intro-poster.jpg ~/backups/video-2026-12-19/
B=https://raw.githubusercontent.com/tri4god3/economic-driving-school/f4a1cd0/media
curl -fsSL -o /tmp/edsv.mp4 $B/eds-intro.mp4
curl -fsSL -o /tmp/edsp.jpg $B/eds-intro-poster.jpg
echo "c4b3a46d35623605f4116119f021a0d899878ae7e4c4d983da66c6fb3820a519  /tmp/edsv.mp4" | sha256sum -c
echo "03cdb596716009c73a472ee32353069ceaa4f8b804981dfa26718283c30ea5f7  /tmp/edsp.jpg" | sha256sum -c
mv /tmp/edsv.mp4 eds-intro.mp4
mv /tmp/edsp.jpg eds-intro-poster.jpg
chmod 644 eds-intro.mp4 eds-intro-poster.jpg
ls -la eds-intro* ~/backups/video-2026-12-19/
echo ALL-DONE
