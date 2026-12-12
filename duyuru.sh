#!/bin/bash
# duyuru.sh duyurular.txt dosyasından kulübün sayfasını üretir

KAYNAK="$HOME/kulup-sunucu/duyurular.txt"
SAYFA="/srv/kulup/index.html"
SAYI=$(grep -cve '^\s*$' "$KAYNAK")
ZAMAN=$(date)

cat << HTML > "$SAYFA"
<!DOCTYPE html>
<html lang="tr">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>kulup@sunucu: ~</title>
<style>
  * { box-sizing: border-box; margin: 0; padding: 0; }
  body {
    background: #0a0e14;
    color: #39ff14;
    font-family: 'Fira Code', 'Cascadia Code', 'Consolas', 'Courier New', monospace;
    min-height: 100vh;
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 24px;
  }
  .terminal {
    width: 100%;
    max-width: 780px;
    background: #0f141c;
    border: 1px solid #233044;
    border-radius: 10px;
    box-shadow: 0 20px 60px rgba(0, 0, 0, 0.75);
    overflow: hidden;
  }
  .titlebar {
    background: #18202c;
    padding: 12px 16px;
    display: flex;
    align-items: center;
    gap: 8px;
    border-bottom: 1px solid #233044;
  }
  .dot { width: 12px; height: 12px; border-radius: 50%; display: inline-block; }
  .red { background: #ff5f56; }
  .yellow { background: #ffbd2e; }
  .green { background: #27c93f; }
  .title-text {
    margin-left: 10px;
    color: #8b9bb4;
    font-size: 0.85rem;
  }
  .screen { padding: 26px 28px; line-height: 1.75; }
  .prompt {
    color: #5ccfe6;
    font-size: 0.95rem;
  }
  .prompt .user {
    color: #39ff14;
    font-weight: bold;
  }
  .prompt .cmd {
    color: #e6edf3;
  }
  .top-prompt { margin-bottom: 16px; }
  .bottom-prompt { margin-top: 20px; }
  h1 {
    font-size: 1.4rem;
    color: #e6edf3;
    border-left: 4px solid #39ff14;
    padding-left: 12px;
    margin-bottom: 8px;
    letter-spacing: 0.5px;
  }
  .meta {
    color: #8b9bb4;
    font-size: 0.88rem;
    margin-bottom: 18px;
    padding-bottom: 12px;
    border-bottom: 1px dashed #233044;
  }
  ul {
    list-style: none;
    display: flex;
    flex-direction: column;
    gap: 6px;
  }
  li {
    color: #c9d1d9;
    padding: 4px 8px;
    border-radius: 4px;
    transition: background-color 0.15s, color 0.15s, transform 0.15s;
  }
  li:hover {
    background-color: #161f2c;
    color: #ffffff;
    transform: translateX(4px);
  }
  li::before {
    content: "[+] ";
    color: #39ff14;
    font-weight: bold;
  }
  .cursor {
    display: inline-block;
    width: 9px;
    height: 17px;
    background: #39ff14;
    vertical-align: middle;
    margin-left: 4px;
    animation: blink 1s step-end infinite;
  }
  @keyframes blink { 50% { opacity: 0; } }
</style>
</head>
<body>
  <div class="terminal">
    <div class="titlebar">
      <span class="dot red"></span>
      <span class="dot yellow"></span>
      <span class="dot green"></span>
      <span class="title-text">kulup@sunucu: ~</span>
    </div>
    <div class="screen">
      <div class="prompt top-prompt"><span class="user">kulup@sunucu</span>:~$ <span class="cmd">cat duyurular.txt</span></div>
      <h1>Bilişim Kulübü Duyuruları</h1>
      <p class="meta">Son güncelleme: $ZAMAN ($SAYI duyuru)</p>
      <ul>
HTML

while IFS= read -r SATIR; do
    [ -z "$SATIR" ] && continue
    echo "        <li>$SATIR</li>" >> "$SAYFA"
done < "$KAYNAK"

cat << HTML >> "$SAYFA"
      </ul>
      <div class="prompt bottom-prompt"><span class="user">kulup@sunucu</span>:~$ <span class="cursor"></span></div>
    </div>
  </div>
</body>
</html>
HTML
