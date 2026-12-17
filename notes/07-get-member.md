# PowerShell – Get-Member

### **🧠 Benzetme**

> Bir arabanın sadece marka ve modelini görmek yerine motor gücünü, yakıt türünü ve sahip olduğu özellikleri incelemek gibidir. `Get-Member` da PowerShell'deki nesnelerin özelliklerini ve yapabilecekleri işlemleri gösterir.

### **📌 Ne?**

- **Get-Member**, PowerShell komutlarından gelen nesnelerin (Object) özelliklerini ve metotlarını gösteren cmdlet'tir.
- Nesnelerin hangi bilgileri içerdiğini ve hangi işlemleri desteklediğini öğrenmemizi sağlar.
- Kısa adı (Alias): `gm`

### **⚙️ Neden Kullanılır?**

- Komut çıktısında görünmeyen özellikleri keşfetmek.
- Hangi özellikleri filtreleyebileceğimizi öğrenmek.
- PowerShell scriptlerinde nesnelerle doğru şekilde çalışmak.

### **💡 Örnekler**

**1. Servis nesnesinin özelliklerini görüntüleme**

```powershell
Get-Service | Get-Member
```

`Get-Service` komutunun döndürdüğü nesnelerin özelliklerini ve metotlarını listeler.

**2. Yalnızca özellikleri görüntüleme**

```powershell
Get-Service | Get-Member -MemberType Property
```

Servis nesnesinin `Status`, `ServiceName` gibi özelliklerini gösterir.

**3. Belirli bir özelliğin değerini görüntüleme**

```powershell
Get-Service -Name Spooler | Select-Object Name, Status
```

Spooler servisinin adını ve çalışma durumunu gösterir.

### **⚠️ Kritik Bilgiler**

- `Get-Member`, nesnenin özelliklerini ve metotlarını gösterir; bunların mevcut değerlerini listelemek için kullanılmaz.
- `|` işareti, soldaki komutun ürettiği nesneleri sağdaki komuta aktarır.
- `Get-Member` yalnızca inceleme yapar, nesne üzerinde değişiklik gerçekleştirmez.

---

---

#### **SANAL ORTAMDA ÖRNEK ÇALIŞMALAR**

![image.png](images/image-8.png)

### **⚙️ Ekrandaki Sütunlar**

| Sütun | Açıklama |
| --- | --- |
| **Name** | Özellik veya metodun adı |
| **MemberType** | Üyenin türü (Property, Method vb.) |
| **Definition** | Üyenin veri türü ve kullanım bilgisi |

### **💡 Önemli Örnekler**

- **Property (Özellik):** `Status` servisin çalışıp çalışmadığı bilgisini içerir.
- **Method (Metot):** `Start()` servisi başlatmak için kullanılabilir.
- **AliasProperty:** `Name`, `ServiceName` özelliğinin alternatif adıdır.
- **TypeName:** `System.ServiceProcess.ServiceController` servis nesnesinin .NET türüdür.

---

![Ekran görüntüsü 2026-11-29 182243.png](images/Ekran_grnts_2026-11-29_182243.png)

---

⬅️ [Önceki Ders: Modules (Modüller)](06-modules.md) | 🏠 [Ana Sayfa](../README.md) | [Sonraki Ders: Sıralama ve Seçme İşlemleri (Select & Sort)](08-siralama-ve-secme.md) ➡️
