# PowerShell — Background Jobs (Arka Plan İşleri)

### 🧠 Benzetme

> Çamaşır makinesini çalıştırıp 2 saat boyunca kapağının önünde dönmesini izlemek yerine, başlat tuşuna basıp salonda başka işlerini hallediyorsun; makine bitince gidip temiz çamaşırları (sonuçları) içinden alıyorsun.

### 📌 Nasıl Çalışır

- **Temel Mantık (Asenkron Çalışma):** Normalde PowerShell'de uzun süren bir komut (örneğin tüm diskte dosya arama veya 50 sunucudan log çekme) çalıştırdığında konsol kilitlenir ve bitene kadar başka komut yazamazsın. **Background Job (Arka Plan İşi)**, komutu **asynchronously (asenkron / eşzamansız olarak)** arka planda ayrı bir işlemde çalıştırır ve **prompt (komut satırı)** sana anında geri döner.
- **Job Türleri (Nasıl Başlatılır?):**
    - **Yerel İşler (**`Start-Job`**):** Kendi bilgisayarında arka planda komut çalıştırır (`Start-Job -ScriptBlock { Get-ChildItem C:\ -Recurse } -Name "DiskTara"`).
    - **Uzak İşler (**`-AsJob` **parametresi):** `Invoke-Command -ComputerName SRV01, SRV02 -ScriptBlock { ... } -AsJob` şeklinde kullanılır. Uzak makinelerde paralel çalışırken senin ekranını hiç kilitlemez.
    - **Zamanlanmış İşler (**`Scheduled Jobs`**):** Windows Görev Zamanlayıcı (Task Scheduler) gibi belirli bir saatte veya tetikleyicide çalışması için `Register-ScheduledJob` ile tanımlanan kalıcı işlerdir.
- **Temel Yönetim Komutları (Yaşam Döngüsü):**
    - `Get-Job`**:** Çalışan veya biten tüm işlerin durumunu listeler. **State (Durum)** sütunu işin `Running` (Çalışıyor), `Completed` (Tamamlandı), `Failed` (Başarısız) veya `Stopped` (Durduruldu) olduğunu gösterir.
    - `Wait-Job`**:** Özellikle script (betik) yazarken, arka plandaki iş bitmeden bir sonraki satıra geçilmemesi için konsolu bekletir.
    - `Receive-Job`**:** Tamamlanan işin ürettiği sonuçları ekrana getirir (`Receive-Job -Id 1` veya `-Name "DiskTara"`).
    - `Stop-Job`**:** Takılan veya artık gerekmeyen, çalışır durumdaki bir işi durdurur.
    - `Remove-Job`**:** İşi bellekten (RAM) tamamen temizler (çalışan bir işi zorla silmek için `-Force` eklenir).
- **Kritik Detaylar (Unutulmaması Gerekenler):**
    - `-Keep` **Parametresi ve** `HasMoreData`**:** `Receive-Job` ile sonucu bir kez okuduğunda PowerShell o veriyi bellekten siler (`HasMoreData` değeri `False` olur). Sonucu tekrar okuyabilmek için mutlaka `Receive-Job -Id 1 -Keep` kullanmalısın.
    - **Parent Job & Child Job (Ana ve Alt İş):** Her işin bir **Parent Job (Ana İş)** ve en az bir **Child Job (Alt İş)** yapısı vardır. Özellikle 5 sunucuya `-AsJob` gönderdiğinde 1 ana iş ve her sunucu için 1'er tane olmak üzere 5 alt iş oluşur (`Get-Job -IncludeChildJob` ile görülür).
    - **Oturuma Bağlıdır & Serileştirme:** Standart job'lar sadece o PowerShell penceresi açık olduğu sürece yaşar; pencereyi kapatırsan tüm işler ve sonuçları silinir. Ayrıca ayrı bir süreçte çalıştıkları için sonuçlar **deserialized (ters serileştirilmiş)** nesne olarak döner.

### 💡 Örnekler

- **Büyük Sunucuda Dosya Arama (Ticket):** Bir kullanıcı *"Ortak dosya sunucusunda* `Fatura_2026` *geçen dosyayı kaybettim"* dedi. 4 TB'lık diskte arama yapmak 15 dakika sürecek. Konsolun kilitlenmemesi için `Start-Job -Name "FaturaAra" -ScriptBlock { Get-ChildItem \\FS01\Ortak -Recurse -Filter "*Fatura_2026*" }` ile işi arka plana atar, o sırada diğer ticket'lara bakarsın.
- **30 Sunucudan Olay Günlüğü (Event Log) Çekme:** Güvenlik incelemesi için 30 sunucunun son 24 saatlik hatalarını çekeceksin. `Invoke-Command -ComputerName (Get-Content .\sunucular.txt) -ScriptBlock { Get-EventLog -LogName System -EntryType Error -Newest 50 } -AsJob` yazıp arka plana gönderirsin; `Get-Job` ile `Completed` olduğunu görünce `Receive-Job -Id 1 -Keep | Export-Csv .\hatalar.csv` ile raporu kaydedersin.
- **Bellek Temizliği:** Gün boyu onlarca arka plan işi çalıştırdın. İşin bittiğinde bellek şişmesin diye `Get-Job | Remove-Job` ile tamamlanan tüm işleri temizlersin.

---

---

#### **SANAL ORTAMDA ÖRNEK ÇALIŞMALAR**

![image.png](images/image-33.png)

`Start-Job -ScriptBlock {Get-ADObject -Filter * -Properties *}` komutuyla Active Directory'deki tüm nesneleri ve özelliklerini sorgulayan işlemi arka plan görevi (**BackgroundJob**) olarak başlatıyoruz; görev `Job1` adıyla ve `1` ID'siyle `Running` (Çalışıyor) durumunda başlıyor. Ardından `Get-Job -Name Job1` ve `Get-Job -Id 1` komutlarıyla bu görevi hem adına hem de ID numarasına göre sorgulayarak durumunun `Completed` (Tamamlandı) olduğunu ve çıktı verisinin hazır (`HasMoreData: True`) bulunduğunu doğruluyoruz

![Ekran görüntüsü 2026-12-17 225047.png](images/Ekran_grnts_2026-12-17_225047.png)

**ÖNEMLİ NOT :**

`Receive-Job` komutunu tekrar çalıştırdığımızda sonuç alamayız; çünkü bu komut çıktıyı yalnızca bir kez gösterir ve sonrasında bellekten siler. Sonuçların bellekte tutulmasını istiyorsak komutu `-Keep` parametresiyle çalıştırmamız gerekir.

---

⬅️ [Önceki Ders: One-to-Many Remoting](24-one-to-many-remoting.md) | 🏠 [Ana Sayfa](../README.md)
