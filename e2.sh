cd ~/public_html/course/course || exit
s(){ grep -noiE "$2" "$1" 2>/dev/null | grep -viE "password|passwd|secret|api_?key|client_?secret" | cut -c1-110 | head -${3:-8}; }
P='action=["'"'"'][^"'"'"']*|location(\.href)?[ :=]+["'"'"'][^"'"'"']*|header\(["'"'"']location[^)]*|(return|cancel|redirect)_?url[^;]{0,80}|thank[a-z_-]*\.php'
for f in register_latest.php act_newregister_candidate-new.php act_newregister_candidate_pay-new.php capture_order.php create_order.php thankyou-new.php thankyou_pro-new.php register_thank_you.php; do
  [ -f "$f" ] && { echo "## $f ($(stat -c %y "$f" | cut -c1-10))"; s "$f" "$P" 6; }
done
echo ALL-DONE
