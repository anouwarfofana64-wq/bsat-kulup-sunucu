# BSAT – Bilişim Kulübü Sunucusu

## 1. Proje Hakkında

Bu proje, Bilişim Sistemleri Altyapı ve Teknolojileri dersi kapsamında hazırlanmıştır.

Projenin amacı, Linux ortamında Nginx kullanarak Bilişim Kulübü için çalışan bir web sunucusu oluşturmaktır. Sunucu, kulüp etkinlikleri ve duyurularını bir web sayfasında yayınlamak için yapılandırılmıştır.

Proje boyunca Linux komutları, dosya ve klasör izinleri, kullanıcı ve grup yönetimi, Bash betikleri, cron, ağ yönetimi, servisler, sistem günlükleri, yedekleme ve Git kullanılmıştır.

## 2. Öğrenci Bilgileri

- **Ad Soyad:** Zaid Aanouwar Fofana
- **Öğrenci Numarası:** B241200561
- **Ders:** Bilişim Sistemleri Altyapı ve Teknolojileri
- **Proje:** Kulüp Sunucusu
- **Sunucu Portu:** 8561
- **İşletim Sistemi:** Ubuntu (WSL)
- **Web Sunucusu:** Nginx

## 3. Proje Adımları

### Adım 0 – GitHub Deposu ve Ortamın Hazırlanması

GitHub üzerinde `bsat-kulup-sunucu` adında herkese açık bir depo oluşturuldu.

SSH anahtarı kullanılarak GitHub bağlantısı yapılandırıldı ve depo Ubuntu ortamına klonlandı.

Proje dosyalarını ve işlem kanıtlarını düzenli tutmak için `kanitlar` klasörü oluşturuldu.

### Adım 1 – Makinenin Tanınması

Sunucunun çalıştığı Linux ortamının temel sistem bilgileri incelendi.

- `free`: Bellek bilgilerini görüntülemek için.
- `df`: Disk kullanımını kontrol etmek için.
- `nproc`: İşlemci çekirdeği sayısını öğrenmek için.
- `ip`: Ağ arayüzlerini ve IP adreslerini görüntülemek için.

Komutların çıktıları `kanitlar/1-makine.txt` dosyasına kaydedildi.

### Adım 2 – Kulüp Klasörünün Oluşturulması

Sunucu dosyalarının tutulacağı `/srv/kulup` klasörü oluşturuldu.

`kulup` adında bir grup oluşturularak mevcut kullanıcı bu gruba eklendi.

Klasörün sahibi ve grup bilgileri ayarlandı. İzinler, sahibin ve grubun okuma, yazma ve çalıştırma; diğer kullanıcıların ise yalnızca okuma ve çalıştırma yetkisine sahip olacağı şekilde düzenlendi.

İşlemlerin çıktıları `kanitlar/2-klasor.txt` dosyasına kaydedildi.

### Adım 3 – Nginx Web Sunucusunun Kurulması

Nginx paketi Ubuntu ortamına kuruldu.

Varsayılan Nginx yapılandırma dosyası düzenlenerek sunucunun `8561` portunu dinlemesi sağlandı.

Web sayfalarının kök dizini `/srv/kulup` olarak ayarlandı.

Yapılandırma `nginx -t` komutuyla kontrol edildi ve Nginx servisi yeniden başlatılarak etkinleştirildi. Ayrıca sistem başlangıcında otomatik çalışması sağlandı.

Kanıt dosyaları:

- `kanitlar/3-nginx.txt`
- `kanitlar/3-nginx-ayar.txt`

### Adım 4 – Duyuru Betiği ve Cron Yapılandırması

Kulüp duyuruları `duyurular.txt` dosyasında tutuldu. Dosyaya etkinlik duyuruları eklendi.

`duyuru.sh` adlı Bash betiği oluşturuldu. Bu betik:

- Duyuru dosyasındaki satır sayısını hesaplar.
- Güncel tarih ve saati alır.
- Duyuruları HTML formatına dönüştürür.
- Oluşturulan sayfayı `/srv/kulup/index.html` konumuna kaydeder.

Betiğin düzenli olarak çalışması için cron yapılandırıldı ve her 5 dakikada bir çalışacak şekilde ayarlandı.

Yeni bir duyuru eklenerek otomatik güncelleme kontrol edildi.

Kanıt dosyası: `kanitlar/4-cron.txt`

### Adım 5 – Ağ Bağlantısının Kontrol Edilmesi

Nginx sunucusunun doğru portu dinleyip dinlemediği kontrol edildi.

`ss` ve `grep` komutlarıyla TCP portu kontrol edildi.

`curl` komutuyla `http://localhost:8561` adresine istek gönderildi ve HTTP yanıtı incelendi.

Sunucunun başarılı şekilde yanıt verdiği ve `200 OK` durum kodunu döndürdüğü doğrulandı.

Web sayfası ayrıca Windows tarayıcısı üzerinden kontrol edildi.

Kanıt dosyası: `kanitlar/5-ag.txt`

### Adım 6 – Sistem Günlüklerinin İncelenmesi

Nginx servisinin systemd günlükleri ve erişim günlükleri incelendi.

`journalctl` komutuyla servis kayıtları, `tail` komutuyla ise Nginx erişim günlüğünün son kayıtları görüntülendi.

Erişim günlüklerinde istemci IP adresi, istek zamanı, istenen sayfa ve HTTP yanıt kodu kontrol edildi.

Kanıt dosyası: `kanitlar/6-gunluk.txt`

### Adım 7 – Yedekleme İşlemi

Sunucu dosyalarının kaybolması durumunda kullanılabilmesi için yedekleme işlemi gerçekleştirildi.

Ev dizininde `yedek` klasörü oluşturuldu.

`/srv/kulup` klasörü, güncel tarihi içeren `kulup-YYYY-AA-GG.tar.gz` biçiminde sıkıştırılmış bir arşive kaydedildi.

Oluşturulan arşivin içeriği açılmadan kontrol edildi.

Kanıt dosyası: `kanitlar/7-yedek.txt`


## 4. Proje Dosya Yapısı

Proje dosyaları aşağıdaki şekilde düzenlenmiştir:

```text
bsat-kulup-sunucu/
│
├── README.md
├── duyuru.sh
├── duyurular.txt
│
└── kanitlar/
    ├── 1-makine.txt
    ├── 2-klasor.txt
    ├── 3-nginx-ayar.txt
    ├── 3-nginx.txt
    ├── 4-cron.txt
    ├── 4-nginx-port.txt
    ├── 5-ag.txt
    ├── 5-duyuru.txt
    ├── 6-cron.txt
    ├── 6-gunluk.txt
    └── 7-yedek.txt
```

## 5. Yapay Zekâ Kullanımı

Proje sürecinde bazı Linux komutları, Nginx yapılandırması ve Bash betikleri hakkında bilgi edinmek için yapay zekâ desteğinden yararlanılmıştır.

Alınan bilgiler incelenmiş ve gerekli komutlar Ubuntu ortamında uygulanarak test edilmiştir. Karşılaşılan hatalar araştırılmış ve çözümleri kontrol edilmiştir.

Projenin kurulumu, yapılandırılması ve test işlemleri uygulamalı olarak gerçekleştirilmiştir.

## 6. Sonuç

Bu proje kapsamında Ubuntu (WSL) üzerinde çalışan bir kulüp web sunucusu kurulmuştur.

Nginx kullanılarak 8561 portunda çalışan bir web sayfası hazırlanmıştır. Bash betiği ve CRON görevi kullanılarak kulüp duyurularının otomatik olarak güncellenmesi sağlanmıştır.

Proje sırasında Nginx yapılandırması, ağ bağlantısı, servis kontrolü, sistem günlükleri ve yedekleme işlemleri test edilmiştir.

Sonuç olarak, Linux sunucu yönetimi ve web sunucusu yapılandırması konularında uygulamalı deneyim kazanılmıştır.
