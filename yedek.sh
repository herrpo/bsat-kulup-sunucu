#!/bin/bash
# yedek.sh /srv/kulup dizinini tarih damgasıyla yedekler

HEDEF_DIZIN="$HOME/yedekler"
TARIH=$(date +%F)
ARSIV="$HEDEF_DIZIN/kulup-$TARIH.tar.gz"

mkdir -p "$HEDEF_DIZIN"
tar -czf "$ARSIV" /srv/kulup
echo "Yedek oluşturuldu: $ARSIV"
