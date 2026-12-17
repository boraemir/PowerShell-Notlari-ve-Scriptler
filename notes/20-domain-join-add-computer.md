# PowerShell – Bilgisayarı Domain'e Dahil Etme (Add-Computer)

## 🧠 Benzetme

Bir şirkete yeni bilgisayar alındığında bu bilgisayarın şirket sistemine kaydedilmesi gerekir. `Add-Computer` komutu, bilgisayarı merkezi yönetim sistemine dahil etmek için kullanılır.

## 📌 Ne?

**Add-Computer**, Windows bilgisayarlarını PowerShell üzerinden bir Active Directory domain'ine dahil etmek için kullanılan cmdlet'tir.

- Bilgisayarı merkezi domain yönetimine dahil eder.
- Bilgisayar hesabının oluşturulacağı OU belirlenebilir.
- İşlem, grafik arayüz kullanılmadan PowerShell üzerinden gerçekleştirilir.

## ⚙️ Neden Kullanılır?

- Yeni bilgisayarları domain'e dahil etmek.
- Bilgisayar hesaplarını ilgili departmanların OU'larına yerleştirmek.
- Kurulum süreçlerini otomatikleştirmek.
- Çok sayıda bilgisayarın yapılandırılmasını kolaylaştırmak.

## 🛠️ 1. PowerShell ile Domain'e Katılma

**Laboratuvar ortamı:**

- Domain: `boremo.com`
- Domain Controller / DNS: `192.168.1.100`
- İstemci: Windows 10 Pro
- Hedef OU: `Ankara → IT`

Windows 10 bilgisayarında PowerShell'i yönetici olarak açıp aşağıdaki komutu çalıştırırız:

```powershell
Add-Computer `
    -DomainName "boremo.com" `
    -OUPath "OU=IT,OU=Ankara,DC=boremo,DC=com" `
    -Credential (Get-Credential) `
    -Restart
```

**Komutun açıklaması:**

| Parametre | Görevi |
| --- | --- |
| `Add-Computer` | Bilgisayarı domain'e dahil eder. |
| `-DomainName` | Katılınacak domain'i belirtir. |
| `-OUPath` | Bilgisayar hesabının oluşturulacağı OU'yu belirtir. |
| `-Credential` | Yetkili domain hesabını kullanır. |
| `Get-Credential` | Kullanıcı adı ve şifre giriş ekranını açar. |
| `-Restart` | İşlem başarılı olunca bilgisayarı yeniden başlatır. |

**Not:** Satır sonundaki ters tırnak (```) PowerShell komutunun sonraki satırda devam etmesini sağlar.

## 🔐 2. Get-Credential Ne İşe Yarar?

`Get-Credential`, domain'e katılma yetkisi bulunan hesabın kimlik bilgilerini güvenli bir giriş penceresinden alır.

Örnek kullanıcı adı:

`BOREMO\Administrator`

Gerçek şirket ortamında Domain Admin kullanmak zorunlu değildir. Domain'e bilgisayar ekleme yetkisi verilmiş bir hesap da kullanılabilir.

## 📁 3. OUPath Neden Önemli?

`-OUPath "OU=IT,OU=Ankara,DC=boremo,DC=com"`

Bu parametreyle bilgisayar hesabını doğrudan ilgili departmanın OU'suna yerleştirebiliriz.

**Active Directory yapısı:**

- boremo.com (Domain)
    - Ankara (OU)
        - IT (OU)
            - Windows 10 bilgisayar hesabı

Bilgisayarın doğru OU'da bulunması, ilgili **Group Policy (GPO)** ayarlarının uygulanabilmesi açısından önemlidir.

## ✅ 4. Domain Bağlantısı Nasıl Kontrol Edilir?

```powershell
Get-CimInstance Win32_ComputerSystem |
Select-Object Name, Domain, PartOfDomain
```

Örnek çıktı:

```
Name     Domain        PartOfDomain
----     ------        ------------
WIN10    boremo.com    True
```

- `Domain`: Bilgisayarın bağlı olduğu domain.
- `PartOfDomain`: Bilgisayarın domain üyesi olup olmadığını gösterir.
- `True`: Bilgisayar domain'e dahildir.

Bu sorgu domain üyeliğini gösterir; mevcut bağlantının sağlıklı olduğunu tek başına doğrulamaz.

## 🔄 5. Bilgisayar Zaten Domain'e Bağlıysa?

Bilgisayar domain'e zaten dahil edilmişse yeniden `Add-Computer` çalıştırmamız gerekmez.

Mevcut bilgisayar hesabını farklı bir OU'ya taşımak için Domain Controller veya AD yönetim araçlarının kurulu olduğu yetkili bir bilgisayarda:

```powershell
Get-ADComputer -Identity "WIN10" |
Move-ADObject -TargetPath "OU=IT,OU=Ankara,DC=boremo,DC=com"
```

`WIN10` yerine bilgisayarın gerçek adı yazılır.

Bu işlem domain üyeliğini yeniden oluşturmaz; AD içerisindeki bilgisayar nesnesinin konumunu değiştirir.

## ⚠️ IT Support İçin Önemli Bilgiler

- Domain'e katılmadan önce istemcinin DNS ayarı Active Directory DNS sunucusunu göstermelidir.
- Domain Controller ile ağ bağlantısı bulunmalıdır.
- İşlem için uygun yetkilere sahip bir domain hesabı gerekir.
- Windows 10 Home, klasik Active Directory domain'ine katılamaz.
- `-OUPath` ile belirtilen OU önceden oluşturulmuş olmalıdır.
- `-Restart` parametresi kullanılmadan önce bilgisayardaki açık çalışmalar kaydedilmelidir.

## 🔑 Terimler

- **Add-Computer:** Bilgisayarı domain'e dahil etme.
- **Domain Join:** Etki alanına katılma.
- **OU – Organizational Unit:** Organizasyon birimi.
- **Get-Credential:** Kimlik bilgilerini alma.
- **Get-ADComputer:** AD bilgisayar nesnesini sorgulama.
- **Move-ADObject:** AD nesnesini başka bir konuma taşıma.
- **Distinguished Name (DN):** Nesnenin Active Directory'deki tam dizin yolu.

## ✅ Akılda Tut

**Add-Computer → Bilgisayarı domain'e dahil eder.**

**DomainName → Hangi domain'e katılacağını belirtir.**

**OUPath → Bilgisayarın hangi OU'ya yerleştirileceğini belirler.**

**Get-Credential → Yetkili hesabın kimlik bilgilerini alır.**

**Move-ADObject → Mevcut AD bilgisayar hesabını başka bir OU'ya taşır.**

**Sonuç:** PowerShell sayesinde domain'e bilgisayar dahil etme işlemlerini komut satırından gerçekleştirebilir, standartlaştırabilir ve otomasyon süreçlerinde kullanabiliriz.

---

⬅️ [Önceki Ders: Active Directory Group Yönetimi](19-ad-group-yonetimi.md) | 🏠 [Ana Sayfa](../README.md) | [Sonraki Ders: WMI ve CIM Teknolojileri](21-wmi-ve-cim.md) ➡️
