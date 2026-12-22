set -e
cd ~/public_html
B=~/backups/gtm-2026-12-21; mkdir -p $B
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
for f in *.html; do
  case "$f" in google*|readme.html|faq_old.html) continue;; esac
  if grep -q GTM-TKCD8WD8 "$f"; then echo "already has tag: $f"; continue; fi
  if ! grep -q '<head><meta charset="utf-8">' "$f"; then echo "SKIPPED (no head line): $f"; continue; fi
  cp -p "$f" $B/
  sed -i '0,/<head><meta charset="utf-8">/{/<head><meta charset="utf-8">/r /tmp/gtm.txt
}' "$f"
  echo "added: $f ($(grep -c GTM-TKCD8WD8 "$f"))"
done
rm -f /tmp/gtm.txt
echo ALL-DONE
