#!/bin/bash

DUYURU="/home/zaf/kulup-sunucu/duyurular.txt"
HEDEF="/srv/kulup/index.html"
TEMP="/srv/kulup/index.html.tmp"

SAYI=$(grep -cve '^[[:space:]]*$' "$DUYURU")
ZAMAN=$(date '+%d.%m.%Y %H:%M:%S')

cat > "$TEMP" <<EOF
<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <title>BSAT Kulup Duyurulari</title>
</head>
<body>
    <h1>BSAT Kulubune Hos Geldiniz!</h1>
    <h2>Guncel Kulup Duyurulari</h2>
    <p>Toplam Duyuru Sayisi: $SAYI</p>
    <p>Son Guncelleme: $ZAMAN</p>
    <ul>
EOF

while IFS= read -r satir
do
    echo "        <li>$satir</li>" >> "$TEMP"
done < "$DUYURU"

cat >> "$TEMP" <<'EOF'
    </ul>
    <p>Bu sayfa otomatik olarak guncellenmektedir.</p>
</body>
</html>
EOF

mv "$TEMP" "$HEDEF"

echo "Duyurular basariyla yayinlandi."
