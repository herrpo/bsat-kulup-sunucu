# BSAT Dönem Projesi: Kulüp Sunucusu

- **Öğrenci:** Arian Nabil 
- **Kullanıcı / Grup:** `herrpo` / `kulup`
- **Web Sunucusu:** Nginx (`8556` portu)
- **Web Kök Dizini:** `/srv/kulup`

## Proje Bileşenleri

- **`duyurular.txt`**: Kulüp duyurularının satır bazlı tutulduğu kaynak dosya.
- **`duyuru.sh`**: `duyurular.txt` dosyasını okuyarak `/srv/kulup/index.html` sayfasını dinamik olarak üreten Bash betiği (`cron` ile her 5 dakikada bir `*/5 * * * *` çalışır).
- **`yedek.sh`**: `/srv/kulup` dizinini tarih damgasıyla `~/yedekler/kulup-YYYY-MM-DD.tar.gz` olarak yedekleyen Bash betiği.

## Kanıt Dosyaları (`kanitlar/`)

1. `1-makine.txt` — Sistem, işletim sistemi ve kullanıcı bilgileri
2. `2-klasor.txt` — `kulup` grubu ve `/srv/kulup` dizin izinleri (`drwxrwxr-x`)
3. `3-nginx.txt` & `3-nginx-ayar.txt` — Nginx servis durumu ve `8556` port yapılandırması
4. `4-cron.txt` — Zamanlanmış görev (`crontab -l`) ve `duyuru.sh` izinleri
5. `5-ag.txt` — `8556` portu dinleme ve `curl` HTTP 200 doğrulaması
6. `6-loglar.txt` — Nginx erişim (`access.log`) ve sistem (`journalctl`) kayıtları
7. `7-yedek.txt` — Yedek arşivi boyutu ve içerik doğrulaması (`tar -tzf`)
