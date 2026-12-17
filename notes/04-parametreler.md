# PowerShell  –  Parametreler

![PowerShell Parametreleri_ Kapsamlı Çalışma Rehberi.png](images/PowerShell_Parametreleri__Kapsaml_alma_Rehberi.png)

### **🧠 Benzetme**

> Bir restoranda "Bana yemek getir" demek genel bir komuttur. "Bana tavuk yemeği getir" dediğinde ise ne istediğini belirtmiş olursun. PowerShell'de parametreler de komutun hangi işlem üzerinde çalışacağını belirlemeye yardımcı olur.

### **📌 Ne?**

**Parameter (Parametre):** PowerShell komutlarının nasıl veya hangi değer üzerinde çalışacağını belirleyen ek bilgilerdir.

Ekran görüntüsündeki örnek:

```powershell
Get-Service -Name Spooler
```

| Bölüm | Açıklama |
| --- | --- |
| `Get-Service` | Command (Komut): Servisleri listeler. |
| `-Name` | Parameter Name (Parametre Adı): Servis adına göre seçim yapar. |
| `Spooler` | Parameter Value (Parametre Değeri): Sorgulanacak servisin adıdır. |

### **⚙️ Parametre Türleri**

**1. Named Parameters (İsimlendirilmiş Parametreler)**

Parametre adı açıkça belirtilerek kullanılır.

```powershell
Get-Service -Name Spooler
```

- `Name` hangi parametrenin kullanıldığını belirtir.
- `Spooler` bu parametreye verilen değerdir.
- Yalnızca Spooler servisinin durumunu gösterir.

**2. Positional Parameters (Konumsal Parametreler)**

- PowerShell'de bazı parametrelerin adını yazmadan doğrudan değerlerini kullanabiliriz.
- `Get-Help Get-Service -Full` komutuyla parametrelerin **Position (Konum)** bilgilerini görebiliriz.
- **Position 0**, parametrenin ilk konumsal değer olarak kullanılabileceğini gösterir.
- Örneğin `Get-Service` komutunda `Name` parametresi Position 0 olduğu için adını yazmadan da aynı çıktıyı alabiliriz.

```powershell
Get-Service -Name Spooler
Get-Service Spooler
```

Her iki komut da **Spooler servisinin durumunu** gösterir.

**✅ Akılda Tut:** `Position 0` olan parametrelerin adını yazmadan, değerlerini doğrudan ilk konuma yazarak kullanabiliriz. Ancak her parametre konumsal değildir.

### **⚠️ Kritik Bilgiler**

- Her parametre konumsal değildir. Bazılarının adını yazmak zorunludur.
- Parametrelerin konum bilgisi `Get-Help` üzerinden öğrenilebilir.
- **Position 0**, ilk konumsal parametreyi ifade eder.
- Kodların daha anlaşılır olması için script yazarken parametre adlarını açıkça belirtmek iyi bir uygulamadır.

---

---

#### **SANAL ORTAMDA ÖRNEK ÇALIŞMALAR**

![image.png](images/image-6.png)

![Ekran görüntüsü 2026-11-29 160107.png](images/Ekran_grnts_2026-11-29_160107.png)

---

⬅️ [Önceki Ders: Update-Help ve Yardım Sistemi](03-update-help.md) | 🏠 [Ana Sayfa](../README.md) | [Sonraki Ders: Aliases (Takma Adlar)](05-aliases.md) ➡️
