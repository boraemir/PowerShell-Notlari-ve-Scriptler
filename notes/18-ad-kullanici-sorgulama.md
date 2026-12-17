# PowerShell – Active Directory Kullanıcı Sorgulamaları

![image.png](images/image-23.png)

Bu komut, **Active Directory içerisindeki tüm kullanıcı hesaplarını listeler.**

- **Get-ADUser:** Active Directory kullanıcı bilgilerini getirir.
- **Filter:** Kullanıcıları belirli koşullara göre filtrelemeyi sağlar.
- `*`**:** Herhangi bir filtreleme koşulu uygulamadan tüm kullanıcıları getirir.

### **⚙️ Neden Kullanılır?**

- Domain üzerindeki kullanıcı hesaplarını görüntülemek.
- Oluşturduğumuz kullanıcıların Active Directory'ye eklenip eklenmediğini kontrol etmek.
- Aktif ve pasif kullanıcı hesaplarını incelemek.

### **💡 Ekran Görüntüsündeki Bilgiler**

| Özellik | Açıklama |
| --- | --- |
| `DistinguishedName` | Kullanıcının AD içerisindeki tam konumu |
| `Enabled` | Hesabın aktif (`True`) veya pasif (`False`) olması |
| `Name` | Kullanıcının adı |
| `SamAccountName` | Domain oturum açma adı |
| `SID` | Kullanıcıya ait güvenlik kimliği |
| `ObjectGUID` | AD nesnesine ait benzersiz kimlik |
| `UserPrincipalName` | Kullanıcının UPN oturum açma adı |

Ekran görüntüsünde `Administrator` aktif, `Guest`, `DefaultAccount` ve `krbtgt` hesapları ise pasif görünüyor.

### **🛠️ Diğer Kullanım Örnekleri**

**Yalnızca aktif kullanıcıları listeleme:**

```powershell
Get-ADUser -Filter 'Enabled -eq $true'
```

**Kullanıcıların yalnızca isimlerini ve durumlarını gösterme:**

```powershell
Get-ADUser -Filter * |
Select-Object Name, SamAccountName, Enabled
```

**Belirli bir kullanıcıyı sorgulama:**

```powershell
Get-ADUser -Identity "e.dikmeci"
```

---

---

![image.png](images/image-24.png)

Bu komut, **Active Directory'deki tüm kullanıcıları getirir ve yalnızca kullanıcı adlarını ve UPN bilgilerini tablo halinde gösterir.**

### **⚙️ Komutun Açıklaması**

| Komut | Görevi |
| --- | --- |
| `Get-ADUser` | Active Directory kullanıcılarını getirir. |
| `-Filter *` | Tüm kullanıcı hesaplarını seçer. |
| `\|` | Çıktıyı sonraki komuta aktarır. |
| `ft` | `Format-Table` komutunun kısa adıdır. |
| `Name` | Kullanıcının AD üzerindeki adını gösterir. |
| `UserPrincipalName` | Kullanıcının UPN oturum açma adını gösterir. |

### **⚠️ Önemli Bilgiler**

- `Format-Table` yalnızca çıktı görünümünü düzenler; Active Directory bilgilerini değiştirmez.
- Ekranda `Administrator`, `Guest` ve `krbtgt` hesaplarının UPN alanları boş görünüyor. Bunun nedeni bu hesaplarda `UserPrincipalName` özelliğinin tanımlanmamış olmasıdır.
- `Get-ADUser -Filter *` aktif ve pasif kullanıcıları birlikte getirir.

---

---

![image.png](images/image-25.png)

Bu komut, **Active Directory'de adı "Bora" ile başlayan kullanıcı hesaplarını bulur ve bilgilerini listeler.**

### **⚙️ Komutun Açıklaması**

| Komut | Görevi |
| --- | --- |
| `Get-ADUser` | Active Directory kullanıcılarını getirir. |
| `-Filter` | Belirli koşullara göre kullanıcıları filtreler. |
| `Name` | Kullanıcının AD üzerindeki adını ifade eder. |
| `-like` | Belirtilen metin kalıbına göre eşleştirme yapar. |
| `"Bora*"` | Adı Bora ile başlayan kullanıcıları bulur. |
| `*` | Sıfır veya daha fazla karakteri temsil eder. |

---

---

![Ekran görüntüsü 2026-12-07 154849.png](images/Ekran_grnts_2026-12-07_154849.png)

Bu komut, **Active Directory'de adı Bora ile başlayan kullanıcıları bulur ve bu hesapların tüm okunabilir özelliklerini listeler.**

### **⚙️ Komutun Açıklaması**

| Komut | Görevi |
| --- | --- |
| `Get-ADUser` | Active Directory kullanıcılarını getirir. |
| `-Filter` | Belirli koşullara göre kullanıcıları filtreler. |
| `Name -like "Bora*"` | Adı Bora ile başlayan kullanıcıları bulur. |
| `-Properties *` | Varsayılan özelliklere ek olarak tüm erişilebilir kullanıcı özelliklerini getirir. |

**Önemli fark:**

- `Get-ADUser -Filter *` → Tüm kullanıcıları getirir.
- `Get-ADUser -Filter * -Properties *` → Tüm kullanıcıları, tüm erişilebilir özellikleriyle getirir.

### **💡 Ekran Görüntüsündeki Önemli Özellikler**

| Özellik | Açıklama |
| --- | --- |
| `Enabled` | Hesap aktif mi? |
| `Created` | Hesap ne zaman oluşturulmuş? |
| `Description` | Hesap açıklaması |
| `EmailAddress` | Kullanıcının e-posta adresi |
| `Department` | Çalıştığı departman |
| `Company` | Çalıştığı şirket |
| `BadLogonCount` | Başarısız oturum açma sayacı |
| `AccountExpirationDate` | Hesabın son kullanma tarihi |
| `DistinguishedName` | Kullanıcının Active Directory'deki konumu |

Ekran görüntünde `Bora Alkan` kullanıcısının aktif olduğu (`Enabled: True`) ve `Ankara → IT` OU'sunda bulunduğu görünüyor.

### **🛠️ IT Support İçin Pratik Örnek**

Tüm özellikleri listelemek yerine yalnızca ihtiyacımız olanları getirebiliriz:

```
Get-ADUser -Identity "b.alkan" `
-Properties Department, EmailAddress, Created |
Select-Object Name, Enabled, Department, EmailAddress, Created
```

Bu komut, kullanıcı hesabının temel bilgilerini daha düzenli görüntüler.

### **⚠️ Önemli Bilgiler**

- `-Properties *` çok sayıda bilgi getirdiğinden büyük ortamlarda gereksiz kaynak tüketebilir. İhtiyacın olan özellikleri belirtmek daha verimlidir.
- Bazı özelliklerin boş görünmesi, Active Directory üzerinde bu bilgilerin tanımlanmamış olmasından kaynaklanabilir.
- Bu komut **kullanıcı şifrelerini göstermez.**

---

---

![image.png](images/image-26.png)

Bu komut, **Active Directory'de adı Bora ile başlayan kullanıcıları bulur ve hesapların ne zaman oluşturulduğunu gösterir.**

### **⚙️ Komutun Açıklaması**

| Komut | Görevi |
| --- | --- |
| `Get-ADUser` | AD kullanıcı bilgilerini getirir. |
| `-Filter` | Kullanıcıları belirli koşullara göre filtreler. |
| `Name -like "Bora*"` | Adı Bora ile başlayan kullanıcıları bulur. |
| `-Properties whenCreated` | Hesabın oluşturulma tarihini de getirir. |

### **💡 Ekran Görüntüsündeki Sonuç**

- **Kullanıcı:** Bora Alkan
- **Hesap Durumu:** True (Aktif)
- **OU:** Ankara → IT
- **whenCreated:** 30.10.2026 – 12:11:14 PM

Yani Bora Alkan'ın Active Directory hesabı **30 Ekim 2026 tarihinde saat 12:11:14'te** oluşturulmuş görünüyor.

---

---

![Ekran görüntüsü 2026-12-07 155948.png](images/Ekran_grnts_2026-12-07_155948.png)

```powershell
Get-ADOrganizationalUnit -Filter {Name -like "Ankara*"}
```

Bu komut, **adı Ankara ile başlayan OU'ları** getirir.

| Parametre | Açıklama |
| --- | --- |
| `Get-ADOrganizationalUnit` | Active Directory'deki OU'ları sorgular. |
| `-Filter` | Belirli koşullara göre filtreleme yapar. |
| `Name -like "Ankara*"` | Adı Ankara ile başlayan OU'ları bulur. |

**Ekrandaki önemli sonuçlar:**

- `Name: Ankara` → OU'nun adı.
- `DistinguishedName: OU=Ankara,DC=boremo,DC=com` → OU'nun Active Directory'deki tam konumu.
- `LinkedGroupPolicyObjects` → OU'ya doğrudan bağlı GPO nesneleri.

### **⚙️ 2. Belirli OU'daki Kullanıcıları Listeleme**

```powershell
Get-ADUser -Filter * -SearchBase "OU=Ankara,DC=boremo,DC=com"
```

Bu komut, **Ankara OU'su ve alt OU'larında bulunan tüm kullanıcı hesaplarını** listeler.

- `-Filter *` → Tüm kullanıcıları seçer.
- `-SearchBase` → Aramanın başlayacağı OU konumunu belirler.
- Varsayılan olarak alt OU'lar da aramaya dahildir.

### **💡 Gerçek IT Support Örneği**

Şirketin Active Directory yapısı:

![image.png](images/image-27.png)

**Yalnızca IT OU'sundaki kullanıcıları görmek istersek:**

```powershell
Get-ADUser -Filter * -SearchBase "OU=IT,OU=Ankara,DC=boremo,DC=com" |
Select-Object Name, SamAccountName, Enabled
```

### **⚠️ Önemli Ayrıntı: SearchScope**

`-SearchBase` aramanın başlangıç konumunu, `-SearchScope` ise ne kadar derine gidileceğini belirler.

| SearchScope | Görevi |
| --- | --- |
| `Base` | Yalnızca belirtilen nesneyi sorgular. |
| `OneLevel` | Belirtilen OU'nun doğrudan içindeki nesneleri arar. |
| `Subtree` | OU ve tüm alt OU'lardaki nesneleri arar. Varsayılandır. |

---

⬅️ [Önceki Ders: Active Directory'de Kullanıcı Oluşturma](17-ad-kullanici-olusturma.md) | 🏠 [Ana Sayfa](../README.md) | [Sonraki Ders: Active Directory Group Yönetimi](19-ad-group-yonetimi.md) ➡️
