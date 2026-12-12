#!/bin/bash
# duyuru.sh duyurular.txt dosyasından kulübün sayfasını üretir

KAYNAK="$HOME/kulup-sunucu/duyurular.txt"
SAYFA="/srv/kulup/index.html"
SAYI=$(grep -cve '^\s*$' "$KAYNAK")
ZAMAN=$(date)

cat << HTML > "$SAYFA"
<!DOCTYPE html>
<html lang="tr">
<head><meta charset="utf-8"><title>Kulüp Duyuruları</title></head>
<body>
<h1>Bilişim Kulübü Duyuruları</h1>
<p>Son güncelleme: $ZAMAN ($SAYI duyuru)</p>
<ul>
HTML

while IFS= read -r SATIR; do
    [ -z "$SATIR" ] && continue
    echo "<li>$SATIR</li>" >> "$SAYFA"
done < "$KAYNAK"

cat << HTML >> "$SAYFA"
</ul>
</body>
</html>
