# PowerShell Console vs PowerShell ISE

![Ekran görüntüsü 2026-11-26 215152.png](images/Ekran_grnts_2026-11-26_215152.png)

### **🧠 Benzetme**

> **PowerShell Console** hesap makinesine işlem yazmak gibidir; komutu girersin ve sonucu hemen alırsın. **PowerShell ISE** ise bir deftere birden fazla işlem yazıp bunları düzenleyerek çalıştırmak gibidir.

### **📌 Ne?**

**1. PowerShell Console (Komut Konsolu)**

- Windows'u komutlarla yönetmemizi sağlayan bir komut satırı ortamıdır.
- Komutlar yazılır ve Enter tuşuyla çalıştırılır.
- Sunucu yönetimi, kullanıcı oluşturma ve servis kontrolü gibi işlemlerde kullanılır.

**2. PowerShell ISE (Integrated Scripting Environment)**

- PowerShell komutlarını ve scriptlerini yazmak, düzenlemek ve test etmek için geliştirilmiş grafik arayüzlü editördür.
- Birden fazla komutu `.ps1` uzantılı dosyada saklayabiliriz.
- Kod renklendirme, otomatik tamamlama ve hata ayıklama (Debugging) özellikleri bulunur.

### **⚙️ Aralarındaki Farklar**

| Özellik | Console | ISE |
| --- | --- | --- |
| Tek komut çalıştırma |  var | var |
| Script yazma | Var, ancak editör sınırlı | Gelişmiş editör |
| Kod renklendirme | Sınırlı | Var |
| Hata ayıklama | Daha sınırlı | Grafik arayüzlü |
| Kullanım amacı | Hızlı yönetim işlemleri | Script geliştirme |

### **⚠️ Kritik Bilgiler**

- PowerShell ISE, **Windows PowerShell 5.1** için geliştirilmiştir.
- Güncel **PowerShell 7** için ISE desteği bulunmaz.
- Microsoft, modern PowerShell script geliştirme işlemleri için **Visual Studio Code + PowerShell Extension** kullanımını önerir.
- Yönetici yetkisi gerektiren komutlarda PowerShell'i **Run as Administrator** ile açmak gerekebilir.

---

#### **GET-SERVICE KOMUTU**

- PowerShell'de Windows servislerini ve çalışma durumlarını görüntülemek için kullanılır.
- Servislerin **Running (Çalışıyor)** veya **Stopped (Durduruldu)** durumlarını gösterir.

![Ekran görüntüsü 2026-11-26 221406.png](images/Ekran_grnts_2026-11-26_221406.png)

---

![Ekran görüntüsü 2026-11-26 221907.png](images/Ekran_grnts_2026-11-26_221907.png)

PowerShell üzerinde `Get-Service -Name Spooler` komutunu kullanarak **Print Spooler (Yazdırma Biriktiricisi)** servisini sorguluyoruz. Burada `-Name` parametresi, servisi adına göre filtrelememizi sağlar. Komut çalıştırıldığında servisin adı, görünen adı ve mevcut durumu (**Running / Stopped**) ekrana yazdırılır.

---

---

### **PowerShell ISE**

![Ekran görüntüsü 2026-11-26 222225.png](images/Ekran_grnts_2026-11-26_222225.png)

![image.png](images/image.png)

**PowerShell ISE**, birden fazla PowerShell komutunu tek bir betik (Script) içerisinde yazmamızı, düzenlememizi ve çalıştırmamızı sağlar. Örnekte iki farklı komut yazıyoruz ve **F5** tuşuna basarak tüm betiği çalıştırıyoruz. Ardından, komutların sonuçlarını alt bölümdeki **Console (Konsol)** ekranından görüntülüyoruz.

---

🏠 [Ana Sayfa](../README.md) | [Sonraki Ders: Cmdlets (Komutlar)](02-cmdlets.md) ➡️
