# PowerShell – Değişkenler (Variables)

## **🧠 Benzetme**

> Değişkenleri etiketli saklama kutuları gibi düşün. Kutulara isim verip içlerine sayılar, metinler, kullanıcı bilgileri veya servis bilgileri koyabilirsin. Daha sonra bu bilgileri yeniden kullanabilir, değiştirebilir ve üzerlerinde işlemler gerçekleştirebilirsin.

## **1. 📌 Değişken (Variable) Nedir?**

**Variable (Değişken)**, PowerShell'de verileri saklamak ve gerektiğinde tekrar kullanmak için oluşturulan isimlendirilmiş alanlardır.

- `$` işaretiyle tanımlanır.
- `=` operatörüyle değer atanır.
- Bir değişkende sayı, metin, dizi veya nesne saklanabilir.
- Değişkenlerin değerleri sonradan değiştirilebilir.
- PowerShell'de değişkenler varsayılan olarak dinamik türlendirilir.

**Örnek:**

```powershell
$isim = "Bora"
$yas = 23
$meslek = "IT Specialist"

Write-Host "$isim - $yas - $meslek"
```

Çıktı:

```
Bora - 23 - IT Specialist
```

## **2. ⚙️ Değişken Tanımlama Kuralları**

| Kural | Örnek |
| --- | --- |
| `$` ile başlar | `$kullanici` |
| `=` ile değer atanır | `$sayi = 10` |
| Büyük/küçük harfe duyarsızdır | `$isim` ve `$ISIM` aynı değişken |
| Boşluk içeren adlar özel sözdizimi gerektirir | `${Kullanici Adi}` |
| Anlamlı isimler tercih edilir | `$SunucuIP` |

**Örnek:**

```powershell
$server = "SERVER01"
$server = "SERVER02"

$server
```

Çıktı: `SERVER02`

Çünkü aynı değişkene yeni değer atandığında önceki değer değiştirilir.

## **3. 📊 Veri Türleri (Data Types)**

PowerShell'de değişkenlerin sakladığı verilerin türleri bulunur.

| Veri türü | Açıklama | Örnek |
| --- | --- | --- |
| `String` | Metin | `$ad = "Bora"` |
| `Int32` | Tam sayı | `$yas = 24` |
| `Double` | Ondalıklı sayı | `$oran = 15.5` |
| `Boolean` | Doğru/yanlış | `$aktif = $true` |
| `Array` | Birden fazla değer | `$ipler = @(1,2,3)` |
| `Hashtable` | Anahtar-değer verileri | `$bilgi = @{Ad="Bora"}` |
| `Object` | Servis, işlem gibi nesneler | `$servis = Get-Service Spooler` |

### **Veri türü nasıl öğrenilir?**

```powershell
$sayi = 25
$sayi.GetType().Name
```

Çıktı: `Int32`

**Veri türünü kendimiz de belirleyebiliriz:**

```powershell
[int]$sayi = 25
[string]$isim = "Bora"
[bool]$aktif = $true
```

Bu şekilde tür belirtilirse PowerShell, atanan yeni değerleri ilgili türe dönüştürmeye çalışır. Dönüştüremezse hata verir.

## **4. 🔢 Değişkenlerle Matematiksel İşlemler**

| Operatör | Anlamı | Örnek |
| --- | --- | --- |
| `+` | Toplama | `$a + $b` |
| `-` | Çıkarma | `$a - $b` |
| `*` | Çarpma | `$a * $b` |
| `/` | Bölme | `$a / $b` |
| `%` | Kalan | `$a % $b` |
| `++` | 1 artırma | `$a++` |
| `--` | 1 azaltma | `$a--` |
| `+=` | Değere ekleme | `$a += 5` |
| `-=` | Değerden çıkarma | `$a -= 5` |

**Örnek:**

```powershell
$sayi = 10

$sayi += 5
$sayi++
$sayi
```

Çıktı: `16`

- Önce 10 vardı.
- `+= 5` ile 15 oldu.
- `++` ile 16 oldu.

## **5. ⌨️ Kullanıcıdan Veri Alma (Read-Host)**

`Read-Host`, PowerShell çalışırken kullanıcıdan bilgi girmesini ister.

```powershell
$isim = Read-Host "Adinizi girin"

Write-Host "Merhaba $isim"
```

### **İki sayıyı toplama**

```powershell
$sayi1 = [int](Read-Host "Birinci sayi")
$sayi2 = [int](Read-Host "Ikinci sayi")

$toplam = $sayi1 + $sayi2

Write-Host "Toplam: $toplam"
```

**⚠️ Önemli:** `Read-Host` varsayılan olarak metin döndürür. `[int]` kullanmazsak `10` ve `20` değerleri matematiksel olarak toplanmak yerine `1020` şeklinde birleştirilebilir.

Geçersiz sayı girildiğinde `[int]` dönüşümü hata oluşturur. Profesyonel scriptlerde giriş doğrulama yapılmalıdır.

#### **ALIŞTIRMALAR**

![Ekran görüntüsü 2026-12-01 004901.png](images/Ekran_grnts_2026-12-01_004901.png)

![Ekran görüntüsü 2026-12-01 011029.png](images/Ekran_grnts_2026-12-01_011029.png)

## **6. 📝 Metin Değişkenleri ve Tırnak İşaretleri**

PowerShell'de tek ve çift tırnak farklı davranır.

```powershell
$isim = "Bora"

Write-Host "Merhaba $isim"
Write-Host 'Merhaba $isim'
```

Çıktı:

```
Merhaba Bora
Merhaba $isim
```

- **Çift tırnak** `" "`**:** Değişkenin değerini metne yerleştirir.
- **Tek tırnak** `' '` **:** İçeriği olduğu gibi kullanır.

Bir nesnenin özelliğini metne eklemek için `$()` kullanılır:

```powershell
$servis = Get-Service Spooler

Write-Host "Servis durumu: $($servis.Status)"
```

`$()` içerisindeki ifade değerlendirilir ve sonucu metne eklenir.

Microsoft Learn

## **7. 📚 Array (Dizi) Değişkenleri**

**Array (Dizi)**, bir değişken içerisinde birden fazla değer saklamamızı sağlar.

```powershell
$serverlar = @("SERVER01", "SERVER02", "SERVER03")
```

Bu değişken içerisinde üç sunucu adı bulunur.

**Elemanlara erişim:**

```powershell
$serverlar[0]
$serverlar[1]
$serverlar[2]
```

Çıktı sırasıyla `SERVER01`, `SERVER02`, `SERVER03` olur.

**Önemli:** Dizilerde sayma sıfırdan başlar.

Diğer işlemler:

```powershell
$serverlar.Count
$serverlar += "SERVER04"
```

- `.Count` → Eleman sayısını verir.
- `+=` → Diziye yeni eleman eklenmiş bir dizi oluşturur.

### **IT Support örneği**

```powershell
$serverlar = @("SERVER01", "SERVER02", "SERVER03")

foreach ($server in $serverlar) {
    Write-Host "Kontrol edilecek sunucu: $server"
}
```

Böylece sunucu isimleri tek tek işlenir.

## **8. 🗂️ Hashtable (Anahtar-Değer Yapısı)**

Birden fazla bilgiyi isimlendirilmiş alanlar halinde saklamak için kullanılır.

```powershell
$bilgisayar = @{
    Ad = "PC01"
    IP = "192.168.1.150"
    Departman = "Muhasebe"
}
```

Bilgilere erişmek için:

```powershell
$bilgisayar.Ad
$bilgisayar.IP
$bilgisayar.Departman
```

**Nerede kullanılır?**

Bir bilgisayarın IP adresini, departmanını ve adını tek bir değişkende tutmak istediğimizde kullanışlıdır.

Hashtable'da alanların sıralı tutulması gerekiyorsa `[ordered]@{}` kullanılabilir.

---

---

⬅️ [Önceki Ders: Pipeline: ByValue ve ByPropertyName Teknikleri](13-pipeline-byvalue-bypropertyname.md) | 🏠 [Ana Sayfa](../README.md) | [Sonraki Ders: Snippets Kullanımı ve IF Blokları](15-snippets-ve-if-bloklari.md) ➡️
