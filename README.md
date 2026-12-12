# BSAT Dönem Projesi: Kulüp Sunucusu

- **Öğrenci:** Arian Nabil
- **Kullanıcı / Grup:** `herrpo` / `kulup`
- **Web Sunucusu:** Nginx (`8556` portu)
- **Web Kök Dizini:** `/srv/kulup`

## Adımlarda Yapılan İşlemler ve Kanıtlar

1. **Sistem Bilgilerinin Toplanması (`kanitlar/1-makine.txt`):** Sanal makinenin bellek (RAM), disk kullanımı, işlemci çekirdek sayısı ve IP adresi bilgileri komut satırından sorgulanarak kayıt altına alındı.
2. **Grup ve Klasör Yetkilendirmesi (`kanitlar/2-klasor.txt`):** `kulup` grubu oluşturularak kullanıcı bu gruba eklendi, `/srv/kulup` dizininin sahipliği `herrpo:kulup` ve izinleri `775` (`drwxrwxr-x`) olarak ayarlandı.
3. **Nginx Yapılandırması (`kanitlar/3-nginx.txt`, `kanitlar/3-nginx-ayar.txt`):** Nginx web sunucusu kuruldu ve okul numaramın son üç hanesine göre `8556` portundan `/srv/kulup` dizinini sunacak şekilde yapılandırıldı.
4. **Otomatik Duyuru Betiği ve Cron (`duyuru.sh`, `duyurular.txt`, `kanitlar/4-cron.txt`):** `duyurular.txt` içindeki satırları okuyup `/srv/kulup/index.html` sayfasını üreten `duyuru.sh` betiği tamamlandı ve `crontab` ile her 5 dakikada bir (`*/5 * * * *`) otomatik çalışacak şekilde zamanlandı.
5. **Ağ ve Port Doğrulaması (`kanitlar/5-ag.txt`):** Sunucunun `8556` portunu dinlediği `ss` komutuyla doğrulandı ve `curl` ile HTTP `200 OK` yanıtı alınarak bağlantı test edildi.
6. **Günlük (Log) Kayıtlarının İncelenmesi (`kanitlar/6-gunluk.txt`):** Nginx servis günlükleri (`journalctl -u nginx`) ve son 5 erişim kaydı (`access.log`) incelenerek kanıt dosyasına eklendi.
7. **Yedekleme Betiği ve Arşiv Kontrolü (`yedek.sh`, `kanitlar/7-yedek.txt`):** `/srv/kulup` dizinini tarih damgasıyla `~/yedek/kulup-YYYY-MM-DD.tar.gz` olarak arşivleyen `yedek.sh` betiği yazıldı, çalıştırıldı ve arşiv içeriği `tar -tzf` ile doğrulandı.

## Yapay Zeka Kullanım Beyanı

Proje sürecinde komut sözdizimi doğrulaması, VirtualBox port yönlendirme hatasının giderilmesi ve teslim öncesi dosya/rubrik kontrolü aşamalarında yapay zeka desteğinden yararlanılmıştır. Tüm komutlar, betikler ve sunucu yapılandırmaları yerel Kali Linux sanal makinemde tarafımdan uygulanmış, test edilmiş ve doğrulanmıştır.
