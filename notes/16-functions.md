# PowerShell – Functions (Fonksiyonlar)

### **🧠 Benzetme**

> Bir hesap makinesini düşün. Toplama işlemini her seferinde sıfırdan programlamak yerine, bir toplama fonksiyonu oluşturursun. Ona iki sayı verirsin ve sana sonucu döndürür.

### **📌 Ne?**

**Function (Fonksiyon)**, belirli bir işlemi gerçekleştirmek için oluşturduğumuz, tekrar kullanılabilir komut bloğudur.

- Tekrar eden kodları yeniden yazmayı önler.
- Dışarıdan parametre alabilir.
- İşlem yaparak sonuç döndürebilir.
- IT otomasyonlarında servis kontrolü, kullanıcı oluşturma ve raporlama gibi işlemlerde kullanılır.

## **1. Basit Bir Fonksiyon Oluşturalım**

```powershell
function Sum {
    $number1 = 10
    $number2 = 20

    $result = $number1 + $number2
    return $result
}

Sum
```

Çıktı: `30`

Burada:

- `function Sum` → Fonksiyonun adını belirler.
- `{ }` → Fonksiyonun çalıştıracağı kodları içerir.
- `$result` → Toplama sonucunu saklar.
- `return` → Sonucu PowerShell çıktı akışına göndererek fonksiyondan çıkar.
- `Sum` → Fonksiyonu çağırır.

**Sorun:** Bu fonksiyon her çalıştırıldığında 10 ve 20'yi toplar. Farklı sayılar kullanmak için parametrelere ihtiyacımız var.

## **2. Parametreli Fonksiyon (param)**

```powershell
function Sum {
    param(
        [int]$number1,
        [int]$number2
    )

    $result = $number1 + $number2
    return $result
}

Sum -number1 25 -number2 15
```

Çıktı: `40`

- `param()` → Fonksiyonun dışarıdan alacağı değerleri tanımlar.
- `$number1` ve `$number2` → Parametrelerdir.
- `[int]` → Girilen değerlerin tam sayı olmasını ister.

Artık aynı fonksiyonu farklı sayılarla tekrar kullanabiliriz.

## **3. Mandatory = $true Ne İşe Yarar?**

Ekran görüntündeki en önemli kısım:

```powershell
[Parameter(Mandatory=$true)]
[int]$number1
```

**Mandatory (Zorunlu Parametre)**, fonksiyonun çalışması için ilgili parametreye değer verilmesini zorunlu hale getirir.

| Ayar | Anlamı |
| --- | --- |
| `Mandatory=$true` | Parametre zorunlu |
| `Mandatory=$false` | Parametre isteğe bağlı |

Örneğin:

```
Sum
```

Komutu parametresiz çalıştırırsan PowerShell eksik zorunlu değerleri girmeni ister.

```
Supply values for the following parameters:
number1: 20
number2: 30
```

Sonuç: `50`

**Önemli:** Mandatory, `HelpMessage` için kullanılmaz. Parametrenin zorunlu olmasını sağlayan bağımsız bir özelliktir.

## **4. HelpMessage Ne İşe Yarar?**

```powershell
[Parameter(
    Mandatory=$true,
    HelpMessage="Enter the first number"
)]
[int]$number1
```

**HelpMessage (Yardım Mesajı)**, parametreyi kullanacak kişiye hangi değeri girmesi gerektiğini açıklamak için kullanılır.

Zorunlu parametreyi girmediğinde PowerShell sana giriş ekranını gösterir. Konsolda `!?` yazıp Enter'a basarak yardım mesajını görüntüleyebilirsin.

Örneğin:

```powershell
number1: !?

Enter the first number
number1: 25
```

Yani:

- **Mandatory:** Bu değeri girmek zorundasın.
- **HelpMessage:** Hangi değeri girmen gerektiğini açıklar.

## **5. CmdletBinding() Nedir?**

```powershell
[CmdletBinding()]
```

**CmdletBinding**, normal bir fonksiyona PowerShell'in gelişmiş cmdlet davranışlarını kazandırmak için kullanılır.

Böyle fonksiyonlara **Advanced Functions (Gelişmiş Fonksiyonlar)** denir.

### **Neden kullanılır?**

- Fonksiyona `Verbose`, `Debug` ve `ErrorAction` gibi ortak parametreler kazandırır.
- Gelişmiş parametre yönetimini destekler.
- Daha profesyonel ve yönetilebilir fonksiyonlar geliştirmeyi sağlar.

Örneğin `-Verbose` kullanarak bir fonksiyonun yaptığı işlemlere ilişkin ek mesajları görüntüleyebiliriz; ancak fonksiyonda bu mesajları üretmek için `Write-Verbose` kullanılmalıdır.

**Kritik:** Her fonksiyonda `CmdletBinding` kullanmak zorunlu değildir. Ayrıca `[Parameter()]` özniteliği de fonksiyona gelişmiş fonksiyon davranışı kazandırabilir.

## **6. Hocanın Örnek Kodunu Daha Anlaşılır Hale Getirelim**

```powershell

function Sum {

    [CmdletBinding()]
    param(
        [Parameter(
            Mandatory=$true,
            HelpMessage="Birinci sayiyi girin"
        )]
        [int]$number1,

        [Parameter(
            Mandatory=$true,
            HelpMessage="Ikinci sayiyi girin"
        )]
        [int]$number2
    )

    $result = $number1 + $number2

    return $result
}

Sum  --> Fonksiyonu çağırdık
```

### **Kod nasıl çalışıyor?**

1. `function Sum` → Fonksiyon oluşturulur.
2. `[CmdletBinding()]` → Gelişmiş fonksiyon özellikleri etkinleşir.
3. `param()` → İki sayı parametresi tanımlanır.
4. `Mandatory=$true` → İki sayının da girilmesi zorunlu olur.
5. `HelpMessage` → Giriş için yardım açıklaması tanımlanır.
6. `[int]` → Değerler tam sayıya dönüştürülür.
7. `$result` → Sayılar toplanır.
8. `return $result` → Sonuç döndürülür.

İstersen fonksiyonu doğrudan parametre vererek de çağırabilirsin:

```
Sum -number1 50 -number2 75
```

Çıktı: `125`

## **7. IT Support / Specialist İçin Gerçek Örnek**

Şimdi aynı mantığı servis kontrolüne uygulayalım.

```powershell
function Get-ServiceStatus {

    [CmdletBinding()]
    param(
        [Parameter(Mandatory=$true)]
        [string]$ServiceName
    )

    $service = Get-Service -Name $ServiceName

    return $service.Status
}

Get-ServiceStatus -ServiceName Spooler
```

Örneğin Spooler çalışıyorsa `Running` döndürür.

Bu fonksiyonu `W32Time`, `BITS` gibi farklı servisleri sorgulamak için tekrar kullanabiliriz. Servis bulunamazsa `Get-Service` hata bildirir; bunu ayrıca `try/catch` ile yönetebiliriz.

---

⬅️ [Önceki Ders: Snippets Kullanımı ve IF Blokları](15-snippets-ve-if-bloklari.md) | 🏠 [Ana Sayfa](../README.md) | [Sonraki Ders: Active Directory'de Kullanıcı Oluşturma](17-ad-kullanici-olusturma.md) ➡️
