cd ~/public_html/course/course || exit
B=~/backups/gtm-2026-12-21/course; mkdir -p $B
cat > /tmp/gtm.txt <<'GTMEOF'
<!-- Google Tag Manager -->
<script async src="https://www.googletagmanager.com/gtm.js?id=GTM-TKCD8WD8"></script>
<script>
  window.dataLayer = window.dataLayer || [];
  function gtag(){dataLayer.push(arguments);}
  gtag('js', new Date());
</script>
<!-- End Google Tag Manager -->
GTMEOF
for f in register_latest.php register_thank_you.php; do
  if grep -q GTM-TKCD8WD8 "$f"; then echo "already has tag: $f"; continue; fi
  L=$(grep -niE '<head([[:space:]][^>]*)?>' "$f" | head -1 | cut -d: -f1)
  if [ -z "$L" ]; then echo "SKIPPED (no <head>): $f"; continue; fi
  if sed -n "${L}p" "$f" | grep -qi '</head>'; then echo "SKIPPED (head on one line): $f"; continue; fi
  cp -p "$f" $B/
  sed -i "${L}r /tmp/gtm.txt" "$f"
  echo "added: $f after line $L"; sed -n "$((L)),$((L+2))p" "$f" | cut -c1-100
  php -l "$f" 2>&1 | tail -1
done
rm -f /tmp/gtm.txt
echo ALL-DONE
