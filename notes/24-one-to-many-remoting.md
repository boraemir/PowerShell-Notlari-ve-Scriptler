# PowerShell — One To Many Remoting

### 📌 Nasıl Çalışır

- **Temel Mantık (Paralel Yürütme):** Tek bir komutu ağdaki birden fazla bilgisayara **in parallel (paralel / eşzamanlı olarak)** göndermeni sağlar. Bilgisayarlar sırayla beklenmez; hepsi komutu aynı anda çalıştırır (varsayılan eşzamanlı bağlantı sınırı **32** bilgisayardır, `-ThrottleLimit` ile değiştirilebilir).

- **Ana Komut (**`Invoke-Command`**):**
    - Kullanım şekli: `Invoke-Command -ComputerName PC01, PC02, PC03 -ScriptBlock { Get-Service -Name Spooler }` (kısa takma adı / **alias (takma ad)**: `icm`).
    - Uzak makinelerde çalışacak komutlar mutlaka süslü parantez `{ }` içindeki **ScriptBlock (Komut Bloğu)** parametresine yazılır.
- **Veri Yolculuğu (Serialization & Deserialization):**
    - Canlı PowerShell nesneleri ağ kablosundan doğrudan geçemez.
    - **Serialize (Serileştirme):** Her uzak bilgisayar komutu çalıştırdıktan sonra elde ettiği nesne sonuçlarını ağdan taşınabilir bir metin formatı olan **XML**'e dönüştürür (paketler) ve senin bilgisayarına gönderir.
    - **Deserialize (Ters Serileştirme):** Senin bilgisayarın gelen bu XML paketlerini açar, tekrar PowerShell nesnelerine dönüştürür ve yerel **pipeline (boru hattı)** içine aktarır.
- **Hangi Sonuç Kimden Geldi? (**`PSComputerName`**):** Onlarca bilgisayardan dönen çıktılar karışmasın diye PowerShell, her dönen nesneye otomatik olarak `PSComputerName` özelliğini ekler; böylece hangi verinin hangi makineye ait olduğunu net şekilde görürsün.
- **Kritik Kural (Metot Kaybı):** XML'den geri dönüştürülen (deserialized) nesneler canlı değil, birer "fotoğraf" gibidir; özelliklerini (properties) okuyabilirsin ama üzerindeki eylem **method (metot)**'larını (örneğin bir servisi durdurma metodunu) yerel makinende çalıştıramazsın. Bu yüzden filtreleme ve müdahale işlemlerini mutlaka uzak makinede, yani `-ScriptBlock { }` içinde yapmalısın.

### 💡 Örnekler

- **Toplu Servis Kontrolü (Ticket / Kriz Anı):** Şirketteki 20 bilgisayarın yazıcı servisi (`Spooler`) durmuş mu diye kontrol etmen gerekiyor. Tek tek bağlanmak yerine `Invoke-Command -ComputerName (Get-Content .\pc_listesi.txt) -ScriptBlock { Get-Service Spooler }` komutuyla saniyeler içinde tüm makinelerin durumunu tek ekranda listelersin.
- **Toplu Müdahale ve Yeniden Başlatma:** Muhasebe departmanındaki 10 bilgisayarda güvenlik yaması sonrası `wuauserv` (Windows Update) servisini yeniden başlatman gerekiyor. `Invoke-Command` içindeki `-ScriptBlock { Restart-Service wuauserv }` ile işlemi hepsinde aynı anda tamamlarsın.
- **Ağ Performansı İçin Doğru Kullanım:** 50 sunucudan sadece "Hata" (Error) loglarını çekmek istiyorsan, filtrelemeyi (`Where-Object`) kendi bilgisayarında değil `-ScriptBlock` içinde yaparsın. Böylece uzak sunucular sana gereksiz binlerce logu XML'e çevirip ağa yük bindirmez.

---

---

#### **SANAL ORTAMDA ÖRNEK ÇALIŞMALAR**

![image.png](images/image-32.png)

`Get-ADComputer -Filter * | select -ExpandProperty name` komutuyla Active Directory'deki tüm bilgisayarların yalnızca adlarını alıp `$computers` değişkenine atıyor, ardından `$computers` yazarak bu listeyi (`SERVER1`, `MUHASEBEPC01`, `ITPC01`, `FILESERVER01`, `MUHENDISPC01`) görüntülüyoruz. Son olarak `Invoke-Command -ComputerName $computers -ScriptBlock {Get-Service *net*}` komutuyla bu bilgisayarların tamamında eşzamanlı olarak adında `net` geçen servisleri sorguluyor ve sonuçları hangi makineden geldiğini gösteren `PSComputerName` sütunuyla birlikte listeliyoruz.

---

---

⬅️ [Önceki Ders: One-to-One Remoting](23-one-to-one-remoting.md) | 🏠 [Ana Sayfa](../README.md) | [Sonraki Ders: Background Jobs (Arka Plan İşleri)](25-background-jobs.md) ➡️
