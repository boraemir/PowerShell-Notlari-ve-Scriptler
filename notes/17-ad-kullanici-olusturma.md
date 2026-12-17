# PowerShell – Active Directory'de Kullanıcı Oluşturma

### **🧠 Benzetme**

> Bir şirkete yeni çalışan başladığında insan kaynaklarının personel kaydı oluşturması gibi, `New-ADUser` komutuyla da çalışanın Active Directory hesabını oluştururuz. Böylece çalışan domain ortamında kendi hesabıyla oturum açabilir.

## **📌 Ne?**

**New-ADUser**, PowerShell üzerinden Active Directory'de yeni kullanıcı hesapları oluşturmayı sağlayan cmdlet'tir.

- Kullanıcının adı, soyadı ve oturum açma bilgileri belirlenir.
- Başlangıç şifresi atanabilir.
- Kullanıcının hangi OU içerisinde oluşturulacağı seçilir.
- Hesabın aktif olup olmayacağı belirlenebilir.

**Neden kullanılır?** Active Directory Users and Computers üzerinden tek tek hesap oluşturmak yerine işlemleri PowerShell ile otomatikleştirmek için kullanılır.

## **⚙️ 1. Yazdığımız Komut**

![Ekran görüntüsü 2026-12-04 143428.png](images/Ekran_grnts_2026-12-04_143428.png)

Ekran görüntüsündeki örnekte `boremo.com` domain'inde, Ankara şubesinin IT departmanına Erdem Dikmeci adında bir kullanıcı oluşturuluyor.

### **Parametrelerin anlamları**

| Parametre | Görevi |
| --- | --- |
| `New-ADUser` | AD kullanıcısı oluşturur. |
| `-GivenName` | Kullanıcının adı. |
| `-Surname` | Kullanıcının soyadı. |
| `-Name` | AD nesnesinin adı (CN). |
| `-DisplayName` | Görüntülenecek adı. |
| `-SamAccountName` | Geleneksel domain oturum açma adı (`BOREMO\e.dikmeci`). |
| `-UserPrincipalName` | UPN oturum açma adı (`e.dikmeci@boremo.com`). |
| `-AccountPassword` | Kullanıcının başlangıç şifresini belirler. |
| `-ChangePasswordAtLogon $true` | İlk oturum açmada şifre değiştirmesini zorunlu tutar. |
| `-Enabled $true` | Hesabı etkinleştirmeyi ister. |
| `-Path` | Kullanıcının oluşturulacağı OU konumunu belirler. |

Bu parametreler Windows Server 2016 Active Directory modülünde desteklenir. 

## **🔍 2. Önemli Noktaların Mantığı**

- `AccountPassword (Read-Host ... -AsSecureString)`
- `Read-Host` kullanıcıdan şifre girmesini ister.
- `AsSecureString` girilen şifreyi ekranda açıkça göstermeden `SecureString` biçiminde alır.
- Böylece başlangıç şifresini doğrudan scriptin içine yazmamış oluruz.
- `ChangePasswordAtLogon $true`

IT uzmanı yeni çalışana geçici bir başlangıç şifresi verir. Çalışan ilk oturum açtığında kendi şifresini oluşturmak zorundadır.

- `Enabled $true`

Hesabın aktif olmasını sağlar. Ancak verilen şifre domain'in parola politikasına uygun değilse hesap etkinleştirilemeyebilir.

- `Path "OU=IT,OU=Ankara,DC=boremo,DC=com"`

Kullanıcının Active Directory içerisinde nereye ekleneceğini belirler.

## **🛠️ 3. Oluşturulan Kullanıcı Nasıl Kontrol Edilir?**

PowerShell'de:

```powershell
Get-ADUser -Identity "e.dikmeci" -Properties Enabled,UserPrincipalName |
Select-Object Name,SamAccountName,Enabled,UserPrincipalName
```

Bu komut oluşturulan kullanıcının bilgilerini ve hesap durumunu gösterir.

Alternatif olarak:

`Server Manager → Tools → Active Directory Users and Computers → Ankara → IT`

bölümünden hesabı kontrol edebilirsin.

## **💡 4. Gerçek IT Support Senaryosu**

Şirkete 20 yeni çalışan katıldığını düşün.

- Manuel yöntemle Active Directory üzerinden 20 kullanıcıyı tek tek oluşturursun.
- PowerShell kullanarak aynı işlemleri otomatikleştirebilirsin.
- Kullanıcı bilgileri bir CSV dosyasından okunarak hesaplar ilgili OU'lara yerleştirilebilir.
- Gerektiğinde hesaplar ilgili güvenlik gruplarına eklenebilir.

Bu tür işlemler **User Provisioning (Kullanıcı Hesabı Hazırlama)** olarak adlandırılır.

### **⚠️ IT Specialist İçin Önemli Bilgiler**

- `New-ADUser` için Active Directory PowerShell modülü ve yeterli hesap oluşturma yetkisi gerekir.
- Komut normalde başarılı olduğunda çıktı üretmez. `PassThru` parametresiyle oluşturulan kullanıcı nesnesi görüntülenebilir.
- Satır sonundaki ters tırnak ``` karakteri, komutun bir sonraki satırda devam etmesini sağlar. Arkasına boşluk konulmamalıdır.
- Kullanıcı hesabı oluşturmak, bilgisayar veya dosya erişim yetkilerinin otomatik verildiği anlamına gelmez.
- Gerçek şirket ortamında hesap oluşturmadan önce aynı kullanıcı adının mevcut olup olmadığı kontrol edilmelidir.

---

---

#### **Active Directory'ye Toplu Kullanıcı Ekleme (Bulk User Creation)**

### **🧠 Benzetme**

> Bir şirkete 50 yeni çalışan alındığını düşün. İnsan kaynaklarının hazırladığı Excel listesindeki çalışanları tek tek sisteme kaydetmek yerine, PowerShell ile listedeki bilgileri okuyup 50 hesabı otomatik oluşturuyoruz.

### **📌 Ne?**

**Bulk User Creation (Toplu Kullanıcı Oluşturma)**, CSV dosyasındaki kullanıcı bilgilerini PowerShell aracılığıyla Active Directory'ye otomatik olarak aktarma işlemidir.

- **Import-Csv:** CSV dosyasındaki kullanıcı bilgilerini okur.
- **ForEach-Object:** Listedeki kullanıcıları tek tek işler.
- **New-ADUser:** Her kullanıcı için Active Directory hesabı oluşturur.

### **⚙️ Neden Kullanılır?**

- Çok sayıda kullanıcıyı hızlıca oluşturmak.
- Kullanıcı adlarını, departmanlarını ve OU konumlarını standartlaştırmak.
- Manuel veri girişindeki hata riskini azaltmak.
- Yeni çalışanların işe giriş süreçlerini otomatikleştirmek.

## **1. CSV Dosyası Nasıl Hazırlanır?**

 Öncelikle `C:\ADUsers.csv` dosyasını oluşturucaz ve içerisine kullanıcı bilgilerini gireceğiz.

Örnek CSV içeriği:

```
FirstName,LastName,FullName,SAM2,UPN
Ahmet,Yilmaz,Ahmet Yilmaz,a.yilmaz,a.yilmaz@boremo.com
Ayse,Demir,Ayse Demir,a.demir,a.demir@boremo.com
Mehmet,Kaya,Mehmet Kaya,m.kaya,m.kaya@boremo.com
```

Her satır bir kullanıcıyı, her sütun ise kullanıcının bir özelliğini temsil eder.

| Sütun | Açıklama |
| --- | --- |
| `FirstName` | Kullanıcının adı |
| `LastName` | Soyadı |
| `FullName` | Adı ve soyadı |
| `SAM2` | Domain oturum açma adı |
| `UPN` | Kullanıcının UPN adresi |

`SAM2`, hocanın CSV dosyasında kullandığı sütun adıdır. Active Directory'deki gerçek parametre adı `SamAccountName` şeklindedir.

## **2. ⚙️ PowerShell Komutu**

```powershell

# Baslangic sifresini guvenli sekilde al
$password = Read-Host "Gecici sifreyi girin" -AsSecureString

# CSV dosyasindaki kullanicilari oku
Import-Csv "C:\ADUsers.csv" -Delimiter "," | ForEach-Object {

    New-ADUser `
        -GivenName $_.FirstName `
        -Surname $_.LastName `
        -Name $_.FullName `
        -DisplayName $_.FullName `
        -SamAccountName $_.SAM2 `
        -UserPrincipalName $_.UPN `
        -AccountPassword $password `
        -ChangePasswordAtLogon $true `
        -Enabled $true `
        -Path "OU=IT,OU=Ankara,DC=boremo,DC=com"
}
```

### **Kodun çalışma mantığı**

**ADUsers.csv →** Kullanıcı listesi

Import-Csv → Satırları okur

**ForEach-Object →** Her kullanıcıyı tek tek işler

New-ADUser → Hesap oluşturur

**Active Directory**

Ankara → IT → Yeni kullanıcılar

### **Önemli komutların açıklaması**

| Komut | Görevi |
| --- | --- |
| `Import-Csv` | CSV dosyasını okur ve satırları nesnelere dönüştürür. |
| `-Delimiter ","` | Sütunların virgülle ayrıldığını belirtir. |
| `ForEach-Object` | Her CSV satırı için işlemi tekrarlar. |
| `$_` | O anda işlenen kullanıcı satırını temsil eder. |
| `$_.FirstName` | Mevcut satırdaki FirstName bilgisini getirir. |
| `New-ADUser` | AD kullanıcı hesabını oluşturur. |
| `-Path` | Kullanıcının oluşturulacağı OU'yu belirler. |

Örneğin CSV'deki ilk satırda `FirstName = Ahmet` ise PowerShell, `$_.FirstName` ifadesinden `Ahmet` değerini alır. İkinci satıra geçtiğinde aynı ifade `Ayse` değerini alır.

Bu sayede **tek bir New-ADUser komutu, listedeki her kullanıcı için yeniden çalışır.**

## **3. 💡 Kullanıcılar Başarıyla Oluşturuldu mu?**

Kullanıcıları kontrol etmek için:

```powershell
Get-ADUser -Filter * -SearchBase "OU=IT,OU=Ankara,DC=boremo,DC=com" |
Select-Object Name, SamAccountName, Enabled
```

Bu komut belirtilen OU içerisindeki kullanıcıları listeler.

### **⚠️ IT Support İçin Kritik Bilgiler**

- **Şifre güvenliği:** Hocanın örneğindeki `ConvertTo-SecureString -AsPlainText` yöntemi, şifrenin scriptte açık metin olarak bulunması riskini ortadan kaldırmaz. Gerçek ortamlarda parolayı kod içinde sabit tutma.
- **Şifre politikası:** Kullanıcının başlangıç şifresi domain politikasına uygun olmalıdır.
- **Tekrarlanan hesaplar:** Aynı `SamAccountName` ile yeniden kullanıcı oluşturulmaya çalışılırsa hata alınabilir.
- **CSV sütun adları:** CSV'deki `FirstName`, `LastName`, `SAM2` gibi başlıklar kodla eşleşmelidir.
- **Hata yönetimi:** Gerçek şirket otomasyonunda `try/catch`, `-ErrorAction Stop` ve işlem kayıtları kullanılarak her kullanıcının oluşturulma sonucu takip edilmelidir.

---

⬅️ [Önceki Ders: Functions (Fonksiyonlar)](16-functions.md) | 🏠 [Ana Sayfa](../README.md) | [Sonraki Ders: Active Directory Kullanıcı Sorgulamaları](18-ad-kullanici-sorgulama.md) ➡️
