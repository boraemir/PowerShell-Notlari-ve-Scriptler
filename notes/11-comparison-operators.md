# PowerShell – Comparison Operators (Karşılaştırma Operatörleri)

![Ekran görüntüsü 2026-11-30 170744.png](images/Ekran_grnts_2026-11-30_170744.png)

### **🧠 Benzetme**

> Bir şirkette çalışanların maaşlarını, yaşlarını veya isimlerini karşılaştırdığını düşün. PowerShell'de karşılaştırma operatörleri de verilerin eşit, farklı, büyük veya küçük olup olmadığını kontrol eder.

### **📌 Ne?**

**Comparison Operators (Karşılaştırma Operatörleri)**, PowerShell'de iki değeri karşılaştırmak için kullanılır.

- Karşılaştırma sonucunda genellikle **True (Doğru)** veya **False (Yanlış)** döner.
- Sayı, metin ve değişkenleri karşılaştırabiliriz.
- Özellikle filtreleme, koşul oluşturma ve otomasyon işlemlerinde kullanılır.

### **⚙️ 1. Temel Karşılaştırma Operatörleri**

| Operatör | Anlamı | Örnek | Sonuç |
| --- | --- | --- | --- |
| `-eq` | Eşittir | `10 -eq 10` | True |
| `-ne` | Eşit değildir | `10 -ne 5` | True |
| `-gt` | Büyüktür | `10 -gt 5` | True |
| `-lt` | Küçüktür | `10 -lt 5` | False |
| `-ge` | Büyük veya eşittir | `10 -ge 10` | True |
| `-le` | Küçük veya eşittir | `10 -le 15` | True |
| `-like` | Belirtilen kalıba uyar | `"Spooler" -like "Spo*"` | True |
- `like` **operatöründe:**
- → Sıfır veya daha fazla karakteri temsil eder.
- `?` → Tek bir karakteri temsil eder.

Örneğin `"Server01" -like "Server*"` sonucu `True` olur.

### **⚙️ 2. Case-Insensitive ve Case-Sensitive Farkı**

Hocanın slaytında iki farklı karşılaştırma türü bulunuyor.

**Case-Insensitive (Büyük/Küçük Harfe Duyarsız)**

Varsayılan davranıştır. Büyük ve küçük harf ayrımı yapmaz.

```
"Admin" -eq "admin"
```

Sonuç: `True`

**Case-Sensitive (Büyük/Küçük Harfe Duyarlı)**

Operatörün başına `c` eklenir. Harflerin büyüklüğünü de karşılaştırır.

```
"Admin" -ceq "admin"
```

Sonuç: `False`

| Normal | Harfe duyarlı |
| --- | --- |
| `-eq` | `-ceq` |
| `-ne` | `-cne` |
| `-gt` | `-cgt` |
| `-lt` | `-clt` |
| `-ge` | `-cge` |
| `-le` | `-cle` |
| `-like` | `-clike` |

### **💡Pratik Örnekler**

**Örnek 1 – Durdurulmuş servisleri bulma**

```powershell
Get-Service | Where-Object { $_.Status -eq "Stopped" }
```

- `Get-Service` → Servisleri getirir.
- `Where-Object` → Belirttiğimiz koşula göre filtreler.
- `$_` → O anda kontrol edilen servis nesnesidir.
- `.Status` → Servisin durumudur.
- `eq "Stopped"` → Durumu Stopped olanları seçer.

**Örnek 2 – 500 MB'tan fazla RAM kullanan işlemleri bulma**

```powershell
Get-Process | Where-Object { $_.WorkingSet64 -gt 500MB }
```

500 MB'tan fazla fiziksel bellek kullanan işlemleri listeler.

**Örnek 3 – Adı Windows ile başlayan servisleri bulma**

```powershell
Get-Service | Where-Object { $_.DisplayName -like "Windows*" }
```

Görünen adı `Windows` ile başlayan servisleri listeler.

**Örnek 4 – Bir servisin çalışıp çalışmadığını kontrol etme**

```powershell
(Get-Service -Name Spooler).Status -eq "Running"
```

Spooler çalışıyorsa `True`, çalışmıyorsa `False` döner.

### **⚠️ Kritik Bilgiler**

- `eq` atama yapmaz, karşılaştırma yapar. Atama yapmak için `=` kullanılır.
- `like` kalıp eşleştirmesi yapar; `eq` ise eşitlik kontrolü yapar.
- Operatörün başına `c` koyarsan harf duyarlılığı etkinleşir.
- Karşılaştırılan sol taraf bir koleksiyon ise sonuç tek bir True/False yerine eşleşen öğeler olabilir.
- `Where-Object` içinde karşılaştırma operatörleri kullanılarak nesneler filtrelenebilir.

---

---

#### **SANAL ORTAMDA YAPTIĞIM KÜÇÜK ALIŞTIRMALAR**

![image.png](images/image-16.png)

---

![image.png](images/image-17.png)

---

![image.png](images/image-18.png)

![image.png](images/image-19.png)

---

## **💻 PowerShell – Where ve Where-Object Arasındaki Fark**

 **İki komut da aynı sonucu verir.** İkisi de yalnızca çalışan (Running) servisleri listeler. Ancak yazım şekilleri ve kullanım esneklikleri farklıdır.

### **📌 1. Kısa Kullanım (Simplified Syntax)**

```powershell
Get-Service | Where Status -eq "Running"
```

- `Where` → `Where-Object` komutunun kısa adıdır (Alias).
- `Status` → Kontrol edilecek özellik.
- `eq "Running"` → Durumu Running olanları seçer.
- Basit karşılaştırmalarda kullanılır.

### **📌 2. Script Block Kullanımı**

```powershell
Get-Service | Where-Object { $_.Status -eq "Running" }
```

- `{ }` → Koşulun yazıldığı Script Block.
- `$_` → Pipeline'dan gelen mevcut nesne.
- `.Status` → Nesnenin kontrol edilen özelliği.
- Birden fazla veya karmaşık koşul yazılabilir.

### **💡 Aralarındaki Temel Fark**

| Özellik | Kısa kullanım | Script Block |
| --- | --- | --- |
| Çalışan servisleri listeler | Evet | Evet |
| Yazımı | Daha kısa | Daha ayrıntılı |
| Birden fazla koşul | Sınırlı | Evet |
| Karmaşık filtreleme | Sınırlı | Evet |

**Örnek – Birden fazla koşul**

```powershell
Get-Service | Where-Object {
    $_.Status -eq "Running" -and
    $_.Name -like "Win*"
}
```

Bu komut hem çalışan hem de servis adı `Win` ile başlayan servisleri getirir.

### **✅ Akılda Tut**

- `Where Status -eq "Running"` → Basit filtreleme için yeterli.
- `Where-Object { $_.Status -eq "Running" }` → Daha esnek, karmaşık koşulları destekler.

**IT Support olarak:** Hızlı sorgulamalarda kısa kullanımı, otomasyon scriptlerinde ve birden fazla koşul gerektiğinde Script Block kullanımını tercih edebilirsin.

*Not: Kısa karşılaştırma sözdizimi PowerShell 3.0 ve sonraki sürümlerde desteklenir.*

---

---

#### **ACTIVE DIRECTORY’DE FİLTRELEME**

![Ekran görüntüsü 2026-11-30 175447.png](images/Ekran_grnts_2026-11-30_175447.png)

![Ekran görüntüsü 2026-11-30 175641.png](images/Ekran_grnts_2026-11-30_175641.png)

![Ekran görüntüsü 2026-11-30 175720.png](images/Ekran_grnts_2026-11-30_175720.png)

---

⬅️ [Önceki Ders: Sonuçların Dışarıya Aktarılması (Exporting Output)](10-disariya-aktarma-export.md) | 🏠 [Ana Sayfa](../README.md) | [Sonraki Ders: Enumeration (Öğeleri Tek Tek İşleme)](12-enumeration.md) ➡️
