set -e
cd ~/public_html
mkdir -p ~/backups/licensed-2026-12-19
F=$(grep -lis "approved" *.html | grep -v '^readme.html$' || true)
echo "files: $F"
cp -p $F ~/backups/licensed-2026-12-19/
sed -i -e 's|Receive a DMV-approved Certificate of Completion when you pass\.|Receive your Certificate of Completion from a DMV-licensed school when you pass.|' -e 's|DMV-approved|DMV-licensed|g' -e 's|DMV approved|DMV licensed|g' -e 's|DMV-Approved|DMV-Licensed|g' -e 's|DMV Approved|DMV Licensed|g' $F
echo "--- left with 'approved':"; grep -ni "approved" $F | cut -c1-160 || echo none
echo "--- sha:"; sha256sum $F
echo ALL-DONE
