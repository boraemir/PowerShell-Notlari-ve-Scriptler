# PowerShell — One To One Remoting

### 📌 Nasıl Çalışır

- **Temel Mantık:** Tek bir uzak bilgisayara etkileşimli (interactive) bir **shell prompt** üzerinden bağlanmanı sağlar. Bağlantı kurulduğunda yazdığın her komut doğrudan o uzak bilgisayarda çalışır ve sonuçlar senin pencerende görünür.
- **Ana Komut (**`Enter-PSSession`**):**
    - Bağlantıyı başlatmak için `Enter-PSSession -ComputerName HedefPC` (kısa takma adı / **alias (takma ad)**: `etsn`) kullanılır.
    - Farklı bir yetkili hesapla bağlanman gerekirse `-Credential` parametresi eklenir (örn. `Enter-PSSession -ComputerName SRV01 -Credential domain\admin`).
- **Prompt (Komut Satırı) Değişimi:** Bağlantı başarılı olduğunda komut satırının başı değişir ve `[HedefPC]: PS C:\Users\Admin\Documents>` şeklinde görünür. Bu, artık kendi makinende değil uzak makinede olduğunu gösterir.
- **Oturumu Kapatma (**`Exit-PSSession`**):** İşin bittiğinde uzak makineden çıkıp kendi bilgisayarına dönmek için `Exit-PSSession` (veya kısaca `exit`) yazman yeterlidir; aksi halde yazdığın komutlar uzak makinede çalışmaya devam eder.
- **Sınırları:** Adı üstünde **1:1 (bire-bir)** çalışır; aynı anda sadece **tek bir** uzak bilgisayara bağlanabilirsin. Ayrıca **RDP (Uzak Masaüstü)** gibi grafik arayüz (GUI) açmaz, sadece komut satırı üzerinden çalıştığı için çok az ağ kaynağı tüketir ve karşıdaki kullanıcıyı rahatsız etmez.

### 💡 Örnekler

- **Kullanıcıyı Bölmeden Sorun Giderme (Ticket):** Satış departmanındaki bir kullanıcı *"Outlook donuyor, arka planda bir şey CPU'yu sömürüyor"* dedi. RDP yapıp kullanıcıyı oturumdan atmak yerine `Enter-PSSession -ComputerName SATIS-PC04` ile arka planda girer, `Get-Process` ile hangi işlemin CPU'yu tükettiğini görüp `Stop-Process` ile sonlandırırsın.
- **Sunucu Servisi Kontrolü:** Şirketin dosya sunucusunda (`FS01`) paylaşım klasörüne erişim kesildi. `Enter-PSSession -ComputerName FS01` ile bağlanıp ilgili servisleri (`Get-Service`), olay günlüklerini (`Get-EventLog`) ve disk alanını kontrol edersin.
- **Yanlış Makinede Komut Çalıştırma Riski:** `SRV01` sunucusunda işini bitirdin ama `exit` yazmayı unuttun. Kendi bilgisayarını yeniden başlatmak için `Restart-Computer` yazarsan, kendi bilgisayarın yerine şirket sunucusunu yeniden başlatırsın—bu yüzden satır başındaki `[SRV01]:` ibaresine her zaman dikkat etmelisin.

---

---

#### **SANAL ORTAMDA ÖRNEK ÇALIŞMALAR**

![image.png](images/image-29.png)

`Enter-PSSession` komutunu kullanarak uzak bilgisayarın PowerShell oturumuna erişim sağladık.

---

![Ekran görüntüsü 2026-12-17 192525.png](images/Ekran_grnts_2026-12-17_192525.png)

Uzak oturumla bağlandığımız `ITPC01` bilgisayarında `New-Item c:\remoting.txt` komutuyla `C:\` dizininde yeni bir metin dosyası oluşturuyor, ardından `Add-Content` komutuyla bu dosyanın içine `"Bora Bey was here"` metnini ekliyoruz.

![Ekran görüntüsü 2026-12-17 192636.png](images/Ekran_grnts_2026-12-17_192636.png)

Ardından `ITPC01` bilgisayarını kontrol ederek yaptığımız işlemlerin başarıyla gerçekleştiğini doğruluyoruz.

---

---

![image.png](images/image-30.png)

Uzak oturumla bağlandığımız `ITPC01` bilgisayarında `Get-Service Spooler` komutuyla **Spooler** (Yazdırma Biriktiricisi) servisinin durumunu kontrol ediyor ve çalıştığını (`Running`) görüyoruz. Ardından `Stop-Service Spooler` komutuyla servisi durdurup `Get-Service Spooler` ile durduğunu (`Stopped`) doğruluyoruz. Son olarak `Start-Service Spooler` komutuyla servisi tekrar başlatıyor ve yeniden kontrol ederek çalışır (`Running`) duruma geldiğini teyit ediyoruz.

---

---

![Ekran görüntüsü 2026-12-17 205914.png](images/Ekran_grnts_2026-12-17_205914.png)

![image.png](images/image-31.png)

Uzak oturumla bağlandığımız `ITPC01` bilgisayarında önce `Get-Process` komutuyla sistemde çalışan tüm işlemleri (process) listeliyor ve iki adet `notepad` (ID: `2692` ve `2876`) işleminin aktif olduğunu görüyoruz. Ardından `Stop-Process -Name notepad` komutunu çalıştırarak bu işlemleri sonlandırmak istiyoruz; PowerShell her iki `notepad` işlemi için ayrı ayrı onay (**Confirm**) sorduğunda `Y` (Yes) yanıtını vererek her ikisini de kapatıyoruz.

---

---

---

⬅️ [Önceki Ders: PowerShell Remoting Yapılandırması](22-remoting.md) | 🏠 [Ana Sayfa](../README.md) | [Sonraki Ders: One-to-Many Remoting](24-one-to-many-remoting.md) ➡️
