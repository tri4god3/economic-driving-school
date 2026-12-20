set -e
cd ~/public_html
cp -p index.html ~/backups/video-2026-12-19/index.html
cp -p media/eds-intro-poster.jpg media/eds-intro-poster-v2.jpg
echo "found: poster=$(grep -c 'poster="media/eds-intro-poster.jpg"' index.html) text=$(grep -c 'our DMV-approved Online Driver Education course' index.html) src=$(grep -c 'media/eds-intro.mp4"' index.html)"
sed -i 's|poster="media/eds-intro-poster.jpg"|poster="media/eds-intro-poster-v2.jpg"|; s|our DMV-approved Online Driver Education course|our Online Driver Education course|; s|media/eds-intro.mp4"|media/eds-intro.mp4?v=2"|g' index.html
grep -n 'poster=\|one-minute look\|eds-intro.mp4' index.html | cut -c1-150
echo ALL-DONE
