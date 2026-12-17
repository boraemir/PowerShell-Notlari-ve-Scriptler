# PowerShell — Remoting

### 🧠 Benzetme

> Bir restoran zincirinin sahibisin; 50 şubeye tek tek arabayla gitmek yerine merkezden telsizle tüm şeflere aynı anda *"Fırınları 200 dereceye ayarlayın"* emrini veriyorsun. İşlem onların mutfağında yapılıyor, sana sadece *"Hazır!"* raporu geliyor.

### 📌 Nasıl Çalışır

- **Temel Mantık:** Tek bir bilgisayardan ağdaki bir veya birden fazla uzak bilgisayara bağlanıp, komutların doğrudan ***hedef bilgisayarlarda*** çalışmasını sağlayan teknolojidir. Komut senin makinende değil uzak makinede işlenir; sana sadece çıktı döner.
- **Protokol (WS-MAN) ve Güvenlik Duvarı:**
    - Arka planda açık standart bir protokol olan **WS-Management (WS-MAN)** kullanılır.
    - Web tarayıcılarının kullandığı **HTTP** (varsayılan port: **5985**) ve şifreli **HTTPS** (varsayılan port: **5986**) protokolleri üzerine kuruludur. Bu yapı sayesinde **firewall (güvenlik duvarı)** üzerinden yönlendirilmesi ve kontrol edilmesi çok kolaydır.
- **Windows Servisi (WinRM):** Windows işletim sistemi, WS-MAN protokolünü **Windows Remote Management (WinRM)** adlı arka plan servisi üzerinden çalıştırır.
- **Varsayılan Durum (Server vs. Client):**
    - **Windows Server 2012 ve sonrası** sunucularda **varsayılan olarak açıktır**.
    - **Windows 8, 8.1, 10 (ve 11)** gibi istemci sistemlerde güvenlik nedeniyle **varsayılan olarak kapalıdır**.
- **Etkinleştirme ve Kullanım Modları:**
    - İstemcilerde açmak için yönetici yetkisiyle `Enable-PSRemoting -Force` komutu çalıştırılır (kurumsal ağlarda genellikle **GPO (Grup İlkesi)** ile topluca açılır).
    - **Bire-Bir (1-to-1) Etkileşimli Bağlantı:** `Enter-PSSession -ComputerName PC01` ile tek bir bilgisayara bağlanıp sanki karşısındaymışsın gibi komut yazarsın.
    - **Bire-Çok (1-to-Many) Toplu Komut:** `Invoke-Command -ComputerName PC01, PC02 -ScriptBlock { ... }` ile onlarca makinede aynı anda tek bir komut çalıştırırsın.

### 💡 Örnekler

- **Ticket Çözme (Kullanıcıyı Bölmeden):** Muhasebedeki bir kullanıcı *"Yazıcıdan çıktı alamıyorum"* diye destek talebi açtı. Uzak masaüstü (RDP) ile ekranına bağlanıp işini bölmek yerine, `Enter-PSSession` ile arka planda bilgisayarına girip `Print Spooler` servisini yeniden başlatırsın.
- **Toplu Sistem Kontrolü:** Şirketteki 25 sunucunun disk doluluk oranını kontrol etmen gerekiyor. Tek tek bağlanmak yerine `Invoke-Command` ile 25 sunucuya aynı anda komut gönderip raporları saniyeler içinde kendi ekranına dökersin.
- **İlk Kurulum Sorunu:** Yeni kurulan bir Windows 10 bilgisayara uzaktan PowerShell ile bağlanmaya çalıştığında hata alırsın; çünkü istemci işletim sistemlerinde kapalı gelir. Önce o makinede WinRM servisini ve remoting özelliğini aktif etmen gerekir.

### 🔑 Terimler

- **PowerShell Remoting (Uzaktan PowerShell Yönetimi):** Uzak bilgisayarlara bağlanıp onlar adına komut çalıştırma teknolojisi.
- **WS-Management / WS-MAN (Yönetim için Web Servisleri):** Uzaktan yönetimi sağlayan, HTTP/HTTPS tabanlı açık standart protokol.
- **WinRM / Windows Remote Management (Windows Uzaktan Yönetimi):** Windows'ta WS-MAN protokolünü uygulayan ve çalıştıran sistem servisi.
- **Firewall (Güvenlik Duvarı):** Ağ trafiğini belirlenen kurallara göre filtreleyen güvenlik mekanizması.
- **Client Operating System (İstemci İşletim Sistemi):** Son kullanıcı bilgisayarlarında çalışan Windows 8/10/11 gibi işletim sistemleri.
- **Server Operating System (Sunucu İşletim Sistemi):** Ağ kaynaklarını ve hizmetlerini yöneten Windows Server 2012 ve sonrası sistemler.

### ✅ Akılda Tut

**Sunucuda açık, istemcide kapalı; HTTP üzerinden WinRM ile çalışır, tek komutla yüz bilgisayara emir yağdırır.**

---

---

#### **REMOTE AYARLARI**

![Ekran görüntüsü 2026-12-17 182207.png](images/Ekran_grnts_2026-12-17_182207.png)

![Ekran görüntüsü 2026-12-17 182236.png](images/Ekran_grnts_2026-12-17_182236.png)

![Ekran görüntüsü 2026-12-17 182258.png](images/Ekran_grnts_2026-12-17_182258.png)

![Ekran görüntüsü 2026-12-17 182625.png](images/Ekran_grnts_2026-12-17_182625.png)

**Windows Firewall** altındaki **Inbound Rules** (Gelen Kuralları) bölümüne girip yapılandırma yapmak için yeni bir kural oluşturuyoruz.

---

![Ekran görüntüsü 2026-12-17 183520.png](images/Ekran_grnts_2026-12-17_183520.png)

Yeni gelen kural sihirbazında (**New Inbound Rule Wizard**) kural türü olarak **Predefined** (Önceden Tanımlı) seçeneğini işaretliyor, açılır listeden **Windows Remote Management** kuralını seçerek **Next** ile ilerliyoruz.

---

![Ekran görüntüsü 2026-12-17 183709.png](images/Ekran_grnts_2026-12-17_183709.png)

![Ekran görüntüsü 2026-12-17 183841.png](images/Ekran_grnts_2026-12-17_183841.png)

**Action** (Eylem) adımında gelen bağlantılara izin vermek için **Allow the connection** (Bağlantıya izin ver) seçeneğini işaretliyor ve **Finish** (Bitir) butonuna tıklayarak kural oluşturma işlemini tamamlıyoruz

---

Kural ekleme işlemini tamamladıktan sonra **Group Policy Management Editor** içerisinde **System Services** bölümüne giderek **Windows Remote Management** (WinRM) servisinin başlangıç türünü **Automatic** olarak yapılandırıyoruz.

![Ekran görüntüsü 2026-12-17 184305.png](images/Ekran_grnts_2026-12-17_184305.png)

---

⬅️ [Önceki Ders: WMI ve CIM Teknolojileri](21-wmi-ve-cim.md) | 🏠 [Ana Sayfa](../README.md) | [Sonraki Ders: One-to-One Remoting](23-one-to-one-remoting.md) ➡️
