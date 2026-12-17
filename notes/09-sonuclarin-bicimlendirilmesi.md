# PowerShell – Sonuçların Biçimlendirilmesi (Formatting Output)

### **🧠 Benzetme**

> Excel'deki aynı verileri tablo halinde veya alt alta liste şeklinde görüntülemek gibidir. **Veriler değişmez, yalnızca görünüm değişir.**

### **📌 Ne?**

PowerShell'de komut çıktılarının ekranda nasıl görüneceğini belirlemek için biçimlendirme komutları kullanılır.

- **Format-Table (Tablo Biçimlendirme):** Verileri satır ve sütunlar halinde gösterir.
- **Format-List (Liste Biçimlendirme):** Verileri özellik ve değerleriyle alt alta gösterir.
- Bu komutların kısa adları `ft` ve `fl` şeklindedir.

### **⚙️ 1. Format-Table (Tablo Biçimlendirme)**

Verileri düzenli bir tablo halinde görüntülemek için kullanılır.

```powershell
Get-Service | Format-Table Name, Status
```

Örnek çıktı:

```
Name       Status
----       ------
Spooler    Running
W32Time    Running
BITS       Stopped
```

**Önemli parametreler:**

```powershell
Get-Service | Format-Table -AutoSize
```

Sütun genişliklerini içeriklerine göre ayarlar.

```powershell
Get-Service | Format-Table Name, DisplayName, Status -Wrap
```

Uzun metinlerin kesilmek yerine alt satıra taşınmasını sağlar. (Wrap)

### **⚙️ 2. Format-List (Liste Biçimlendirme)**

Özellikle tek bir nesnenin ayrıntılı özelliklerini incelemek için kullanılır.

```powershell
Get-Service -Name Spooler | Format-List *
```

Örnek çıktıdan bazı bilgiler:

```
Name        : Spooler
DisplayName : Print Spooler
Status      : Running
StartType   : Automatic
```

- işareti, mevcut bütün özelliklerin gösterilmesini ister.
- Çok sayıda özellik içeren nesneleri incelemek için kullanışlıdır.

### **💡 IT Support / Specialist Örnekleri**

| Komut | Görevi |
| --- | --- |
| `Get-Service \| ft` | Servisleri tablo halinde gösterir. |
| `Get-Service \| fl` | Servisleri liste halinde gösterir. |
| `Get-Process \| ft Name, CPU` | İşlem adı ve toplam CPU süresini tablo halinde gösterir. |
| `Get-Service Spooler \| fl *` | Spooler servisinin bütün özelliklerini listeler. |

### **⚠️ Kritik Bilgiler**

- **Format-Table:** Çok sayıda nesneyi karşılaştırmak için uygundur.
- **Format-List:** Bir nesneyi ayrıntılı incelemek için uygundur.
- Biçimlendirme komutları verileri değiştirmez, yalnızca çıktı görünümünü düzenler.
- **Format komutlarını genellikle Pipeline'ın sonunda kullanmalısın.** Çünkü çıktıları normal nesneler yerine biçimlendirme bilgilerine dönüştürürler.

---

---

#### **SANAL ORTAMDA ÖRNEK ÇALIŞMALAR**

![image.png](images/image-14.png)

---

![Ekran görüntüsü 2026-11-29 203957.png](images/Ekran_grnts_2026-11-29_203957.png)

---

![image.png](images/image-15.png)

---

![Ekran görüntüsü 2026-11-29 204407.png](images/Ekran_grnts_2026-11-29_204407.png)

![Ekran görüntüsü 2026-11-29 204503.png](images/Ekran_grnts_2026-11-29_204503.png)

---

![Ekran görüntüsü 2026-11-29 204924.png](images/Ekran_grnts_2026-11-29_204924.png)

---

---

## **💻 PowerShell – Select-Object ve Format-Table Arasındaki Fark**

![Ekran görüntüsü 2026-11-29 205932.png](images/Ekran_grnts_2026-11-29_205932.png)

### **🧠 Benzetme**

> **Select-Object**, Excel dosyasından belirli sütunları seçip üzerinde çalışmaya devam etmek gibidir. **Format-Table** ise verileri ekranda gösterilecek bir tabloya dönüştürmek gibidir.

### **📌 Ne?**

- **Select-Object (Nesne Seçme):** Nesnelerin istediğimiz özelliklerini seçerek yeni nesneler oluşturur. Bu nesneler başka komutlarda kullanılabilir.
- **Format-Table (Tablo Biçimlendirme):** Nesneleri ekranda tablo olarak göstermek için biçimlendirme verilerine dönüştürür.

### **⚙️ Ekrandaki İşlemler**

**1. Format-Table ile hata alınması X**

```powershell
Get-Process notepad,*calc* | ft Name,CPU | Stop-Process
```

- `Get-Process` → Notepad ve Calculator işlemlerini bulur.
- `ft Name,CPU` → İşlemleri tablo biçimine dönüştürür.
- `Stop-Process` → Gelen veriler artık işlem nesnesi olmadığı için hata verir.

**2. Select-Object ile işlemin başarılı olması**

```powershell
Get-Process notepad,*calc* | select Name,CPU | Stop-Process
```

- `Select-Object`, Name ve CPU özelliklerini içeren nesneler oluşturur.
- `Stop-Process`, bu nesnelerdeki `Name` özelliğini kullanarak işlemleri sonlandırabilir.
- **Önemli:** Bunun çalışmasının nedeni `Stop-Process` komutunun `Name` özelliğinden parametre değeri alabilmesidir. Her Select çıktısı her komutla uyumlu değildir. Microsoft Learn+1

### **💡 Aralarındaki Temel Fark**

| Özellik | Select-Object | Format-Table |
| --- | --- | --- |
| Veri seçer | Evet | Görüntülenecek sütunları belirler |
| Nesne çıktısı üretir | Evet | Biçimlendirme nesneleri üretir |
| Sonraki komutlarda kullanılabilir | Uyumluysa evet | Genellikle hayır |
| Temel amaç | Veri işleme | Ekranda gösterme |

### **⚠️ IT Support İçin Kritik Bilgi**

**Format-Table komutunu genellikle Pipeline'ın (**`|`**) en sonunda kullanmalısın.**

Örneğin:

```powershell
Get-Process | Select-Object Name,CPU | Format-Table
```

Bu kullanım doğrudur çünkü önce veriler seçilir, ardından görüntülenir.

İşlemleri sonlandırmak içinse en güvenilir ve sade kullanım:

```powershell
Get-Process notepad,*calc* | Stop-Process
```

Bu komut bulunan işlemleri doğrudan sonlandırır. Çalıştırmadan önce hedef işlemleri kontrol et.

---

⬅️ [Önceki Ders: Sıralama ve Seçme İşlemleri (Select & Sort)](08-siralama-ve-secme.md) | 🏠 [Ana Sayfa](../README.md) | [Sonraki Ders: Sonuçların Dışarıya Aktarılması (Exporting Output)](10-disariya-aktarma-export.md) ➡️
