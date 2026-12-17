# PowerShell – Pipeline ByValue ve ByPropertyName Teknikleri

### **🧠 Benzetme**

> Bir kargo şirketinde paket teslim ettiğini düşün. **ByValue**, paketin kendisine bakarak hangi bölüme gönderileceğini belirler. **ByPropertyName** ise paketin üzerindeki etiketi okuyarak doğru bölümü bulur.

## **📌 1. Önce Pipeline Mantığını Anlayalım**

**Pipeline (**`|`**)**, bir komutun ürettiği verileri başka bir komuta aktarmamızı sağlar.

Ancak önemli bir kural var:

**Her komut, kendisine gönderilen her veri türünü kabul etmez.**

Örneğin:

```powershell
Get-Service -Name Spooler | Stop-Service
```

- `Get-Service` → Spooler servisini nesne olarak getirir.
- `|` → Nesneyi diğer komuta aktarır.
- `Stop-Service` → Gelen servis nesnesini kabul ederek servisi durdurmaya çalışır.

PowerShell, aktarılan veriyi karşı komutun uygun parametresiyle eşleştirir. Buna **Parameter Binding (Parametre Eşleştirme)** denir.

## **⚙️ 2. ByValue (Değere Göre Eşleştirme)**

ByValue, Pipeline üzerinden gelen verinin **türüne bakarak** uygun parametreyle eşleştirilmesidir.

Hocanın örneği:

```powershell
"spooler","mpssvc" | Stop-Service
```

Buradaki işlem:

1. `"spooler","mpssvc"` → İki adet metin (String) oluşturur.
2. Pipeline bu metinleri `Stop-Service` komutuna gönderir.
3. `Stop-Service` komutunun `Name` parametresi, Pipeline üzerinden String değerlerini **ByValue** yöntemiyle kabul eder.
4. Bu isimlere sahip servisler durdurulmaya çalışılır.

**Önemli:** `mpssvc`, Windows Defender Firewall servisidir. Korunan bir servis olduğundan durdurma işlemi reddedilebilir. Pipeline'ın değeri kabul etmesi, servisin mutlaka duracağı anlamına gelmez.

### **Peki neden Stop-Process hata veriyor?**

![image.png](images/image-20.png)

```powershell
"win32calc","notepad" | Stop-Process
```

Çünkü:

- Gönderdiğimiz veriler `String` türündedir.
- `Stop-Process` komutunun `Name` parametresi, doğrudan String Pipeline girdisini **ByValue olarak kabul etmez**.
- Dolayısıyla PowerShell gelen metinleri uygun parametreyle eşleştiremez ve hata verir.

Ama aşağıdaki komut geçerlidir:

```powershell
Stop-Process -Name "notepad"
```

Çünkü burada `-Name` parametresine değeri doğrudan veriyoruz; Pipeline eşleştirmesi yapmıyoruz.

## **⚙️ 3. ByPropertyName (Özellik Adına Göre Eşleştirme)**

ByPropertyName, Pipeline'dan gelen nesnenin **özellik adını**, karşı komutun parametre adıyla eşleştirir.

Örneğin:

```powershell
Get-Process -Name notepad |
Select-Object Name |
Stop-Process
```

Nasıl çalışıyor?

1. `Get-Process` → Notepad işlemini bulur.
2. `Select-Object Name` → Yalnızca `Name` özelliğine sahip yeni bir nesne üretir.
3. `Stop-Process` → Gelen nesnenin `Name` özelliğini kendi `Name` parametresiyle eşleştirir.
4. Notepad işlemini durdurur.

Burada `Stop-Process` metni doğrudan değil, **Name özelliği bulunan bir nesnenin içinden** alır.

![image.png](images/image-21.png)

## **📊 4. ByValue ve ByPropertyName Karşılaştırması**

| Özellik | ByValue | ByPropertyName |
| --- | --- | --- |
| Neye bakar? | Gelen verinin türüne | Nesnenin özellik adına |
| Eşleşme | Uyumlu veri türü | Uyumlu özellik adı ve değeri |
| Örnek | `"Spooler" \| Stop-Service` | `Name` özellikli nesne `\| Stop-Process` |
| Kullanım | Doğrudan nesne/değer aktarımı | Özellik üzerinden aktarım |

**PowerShell önce ByValue ile eşleştirmeyi dener.** Uygun eşleşme bulamazsa ByPropertyName yöntemini kontrol eder.

## **💡 5. IT Support İçin Pratik Komutlar**

Aşağıdaki örneklerde `-WhatIf` kullandım. **Bu parametre gerçek durdurma işlemini gerçekleştirmeden ne yapılacağını gösterir.**

**Örnek 1 – ByValue ile servis nesnesi aktarma**

```powershell
Get-Service -Name Spooler | Stop-Service -WhatIf
```

`Get-Service` komutunun ürettiği `ServiceController` nesnesi, `Stop-Service` komutunun `-InputObject` parametresine ByValue ile bağlanır.

**Örnek 2 – ByValue ile işlem nesnesi aktarma**

```powershell
Get-Process -Name notepad | Stop-Process -WhatIf
```

`Get-Process` bir `Process` nesnesi üretir. `Stop-Process` bu türdeki nesneleri ByValue ile kabul eder.

**Örnek 3 – ByPropertyName ile işlem aktarma**

```powershell
[PSCustomObject]@{Name="notepad"} |
Stop-Process -WhatIf
```

Burada kendi nesnemizi oluşturduk. PowerShell nesnedeki `Name` özelliğini `Stop-Process -Name` parametresiyle eşleştirir.

## **🔎 6. Bir Parametrenin Hangi Yöntemi Desteklediğini Nasıl Öğreniriz?**

PowerShell'de şu komutu çalıştır:

```powershell
Get-Help Stop-Service -Full
```

- `Name` parametresini bulduğunda şu bilgiyi görebilirsin:

![Ekran görüntüsü 2026-11-30 190542.png](images/Ekran_grnts_2026-11-30_190542.png)

```powershell
Accept pipeline input?
True (ByPropertyName, **ByValue**)
```

Aynı işlemi şu komutla yap:

```powershell
Get-Help Stop-Process -Full
```

- `Name` parametresinde:

![Ekran görüntüsü 2026-11-30 190327.png](images/Ekran_grnts_2026-11-30_190327.png)

```powershell
Accept pipeline input?
True (ByPropertyName)
```

Bu bilgiler **Windows PowerShell 5.1** için geçerlidir.

Böylece bir komutun neden Pipeline'dan gelen veriyi kabul edip etmediğini anlayabilirsin.

---

⬅️ [Önceki Ders: Enumeration (Öğeleri Tek Tek İşleme)](12-enumeration.md) | 🏠 [Ana Sayfa](../README.md) | [Sonraki Ders: Değişkenler (Variables)](14-degiskenler-variables.md) ➡️
