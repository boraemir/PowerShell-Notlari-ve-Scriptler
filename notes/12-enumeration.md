# PowerShell – Enumeration (Öğeleri Tek Tek İşleme)

### **🧠 Benzetme**

> Bir öğretmenin sınıftaki öğrencileri sırayla çağırıp her birinin yoklamasını alması gibidir. PowerShell de bir listedeki öğeleri tek tek ele alarak üzerlerinde işlem yapabilir.

### **📌 Ne?**

**Enumeration (Öğeleri Tek Tek İşleme)**, bir koleksiyondaki verilerin sırayla işlenmesidir.

- Birden fazla servis, dosya, kullanıcı veya sayı üzerinde işlem yapabiliriz.
- **ForEach-Object**, Pipeline'dan gelen her nesne için belirlediğimiz komutları çalıştırır.
- `%`, `ForEach-Object` komutunun kısa adıdır (Alias).
- `$_`, o anda işlenen nesneyi temsil eder.

![Ekran görüntüsü 2026-11-30 183214.png](images/Ekran_grnts_2026-11-30_183214.png)

### **⚙️ Ekrandaki Komutlar**

**1. Sayı dizisi oluşturma**

```
1..5
```

`..` operatörü belirtilen aralıkta sayı dizisi oluşturur.

Çıktı:

```
1
2
3
4
5
```

**2. Her öğe için işlem çalıştırma**

```powershell
1..5 | foreach {Get-Random -Maximum 100}
```

- `1..5` → Beş sayı üretir.
- `|` → Sayıları sırayla sonraki komuta aktarır.
- `foreach { }` → Gelen her sayı için içindeki işlemi çalıştırır.
- `Get-Random -Maximum 100` → 0–99 arasında rastgele bir tam sayı üretir.

**Sonuç:** Ekrana 5 rastgele sayı yazdırılır. Burada sayının değeri kullanılmaz; gelen her öğe için bir kez işlem yapılır.

Aynı komutun kısa yazımı:

```powershell
1..5 | % {Get-Random -Maximum 100}
```

İkisi de aynı işlemi yapar.

**3. Belirli servisleri listeleme**

```powershell
Get-Service net*
```

- `Get-Service` → Windows servislerini getirir.
- `net*` → Adı `net` ile başlayan servisleri seçer.
- → Sıfır veya daha fazla karakteri temsil eden joker karakterdir.

Örneğin `Netlogon`, `Netman` gibi servisleri listeler.

**4. Her servisin adını ve durumunu yazdırma**

```powershell
Get-Service net* | % {
    $_.Name + " service is " + $_.Status}
```

Komutun mantığı:

| Bölüm | Görevi |
| --- | --- |
| `Get-Service net*` | İlgili servisleri bulur. |
| `% { }` | Her servisi tek tek işler. |
| `$_` | O anda işlenen servisi temsil eder. |
| `$_.Name` | Servisin adını alır. |
| `" service is "` | İki bilginin arasına metin ekler. |
| `$_.Status` | Servisin çalışma durumunu alır. |
| `+` | Bilgileri metin olarak birleştirir. |

Örnek çıktı:

```
Netlogon service is Running
Netman service is Running
NetSetupSvc service is Stopped
```

### **💡 IT Support / Specialist Örneği**

Şirkette bilgisayarın servislerini kontrol etmek istiyoruz:

```powershell
Get-Service | ForEach-Object {
    $_.Name + " : " + $_.Status
}
```

Bu komut tüm servisleri sırayla işler ve her birinin adını ve çalışma durumunu yazdırır.

Böylece çok sayıda servis için aynı işlemi otomatik gerçekleştirebiliriz.

### **⚠️ Kritik Bilgiler**

- `$_` **sadece bir nesneyi değil, her döngü adımında o anda işlenen nesneyi temsil eder.**
- `ForEach-Object` nesneleri işlemek için kullanılır; yalnızca görüntüleme yapmaz. İçine yazılan komuta göre servis başlatabilir, dosya oluşturabilir veya başka işlemler gerçekleştirebilir.
- PowerShell'de ayrıca `foreach ($item in $liste) { }` şeklinde ayrı bir döngü yapısı vardır. Ekrandaki `foreach`, Pipeline içinde kullanılan `ForEach-Object` takma adıdır.

---

⬅️ [Önceki Ders: Comparison Operators (Karşılaştırma Operatörleri)](11-comparison-operators.md) | 🏠 [Ana Sayfa](../README.md) | [Sonraki Ders: Pipeline: ByValue ve ByPropertyName Teknikleri](13-pipeline-byvalue-bypropertyname.md) ➡️
