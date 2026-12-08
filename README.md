# BSAT Kulüp Sunucusu

## 1. Projenin Amaci

Bu proje, BSAT kulubunun duyurularini bir Linux sunucusu uzerinden yayinlamak icin hazirlanmistir.

Sunucu yonetiminde Linux komutlari, Nginx web sunucusu, Cron otomasyonu ve Git kullanilmistir.

## 2. Kullanilan Teknolojiler

- Linux (Ubuntu)
- Nginx Web Server
- Bash Script
- Cron
- Git ve GitHub

## 3. Proje Dosyalari

- `duyurular.txt` : Kulup duyurularini icerir.
- `duyuru.sh` : Duyurulari HTML sayfasina aktarir.
- `index.html` : Web sitesinin ana sayfasidir.
- `kanitlar/` : Proje boyunca yapilan islemlerin kanit dosyalarini icerir.

## 4. Web Sunucusu

Nginx kullanilarak kulup web sitesi yayinlanmistir.

Web sitesi:
`http://localhost`

Web dosyalarinin bulundugu dizin:
`/srv/kulup/`

## 5. Otomatik Duyuru Sistemi

`duyuru.sh` scripti, duyurular.txt dosyasindaki bilgileri okuyarak index.html dosyasini otomatik olusturur.

Script ayrica toplam duyuru sayisini ve son guncelleme tarihini sayfaya ekler.

## 6. Cron Otomasyonu

Cron kullanilarak duyuru scriptinin her 5 dakikada bir otomatik calismasi saglanmistir.

Zamanlama:
`*/5 * * * *`

## 7. Yedekleme

Web sitesi dosyalari tar.gz formatinda arsivlenerek yedeklenmistir.

Yedekleme dizini:
`~/yedek/`

## 8. Git ve GitHub

Proje dosyalari Git ile takip edilmistir.

Yapilan degisiklikler commit edilerek GitHub deposuna gonderilmistir.

## 9. Sonuc

Bu proje ile Linux sunucu yonetimi, Nginx kurulumu, web sitesi yayinlama, Bash script yazimi, Cron ile otomasyon, yedekleme ve Git kullanimi uygulanmistir.
