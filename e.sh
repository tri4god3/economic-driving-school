cd ~
echo "== course domain root:"; uapi DomainInfo single_domain_data domain=course.economicdrivingschool.com 2>/dev/null | grep -i "documentroot" | head -2
R=$(find ~ -name register_latest.php -not -path "*/backups/*" -not -path "*/.trash/*" 2>/dev/null | head -1); echo "== register page: $R"
D=$(dirname "$R"); cd "$D" || exit
echo "== php files in $D:"; ls *.php | tr '\n' ' '; echo
echo "== pages mentioning payment/thank you/success:"; grep -lisE "thank you|payment (was )?successful|success|receipt|paypal|stripe|authorize\.net|square" *.php | tr '\n' ' '; echo
echo "== where register_latest.php sends the form:"; grep -noiE "<form[^>]*>|location:[^;]*|header\([^)]*\)" register_latest.php | cut -c1-160 | head -12
echo "== has <head>?:"; for f in register_latest.php; do grep -c "<head" $f; done
echo ALL-DONE
