# PowerShell – Active Directory Group Yönetimi

#### **Active Directory'de Güvenlik Grubu Oluşturma (New-ADGroup)**

### **🧠 Benzetme**

> Bir şirkette mühendislerin erişebileceği özel bir arşiv oluşturduğunu düşün. Her mühendise tek tek izin vermek yerine, bir mühendis grubu oluşturup arşiv erişimini bu gruba tanımlarsın.

### **📌 Ne?**

**New-ADGroup**, PowerShell üzerinden Active Directory'de yeni kullanıcı grupları oluşturmayı sağlayan cmdlet'tir.

- Kullanıcıları belirli gruplar altında toplamamızı sağlar.
- Dosya, klasör ve diğer kaynaklara grup üzerinden erişim yetkisi tanımlamayı kolaylaştırır.
- Kullanıcıların erişim izinlerini merkezi olarak yönetmemizi sağlar.

![Ekran görüntüsü 2026-12-09 160717.png](images/Ekran_grnts_2026-12-09_160717.png)

### **⚙️ Ekran Görüntüsündeki Komut**

```powershell
New-ADGroup -Name "Engineers" `
-GroupCategory Security `
-GroupScope Global `
-Path "OU=Mimar_ve_Muhendisler,OU=Ankara,DC=boremo,DC=com"
```

| Parametre | Açıklama |
| --- | --- |
| `New-ADGroup` | Yeni AD grubu oluşturur. |
| `-Name "Engineers"` | Grubun adını Engineers olarak belirler. |
| `-GroupCategory Security` | Grubun güvenlik grubu olmasını sağlar. |
| `-GroupScope Global` | Global kapsamlı grup oluşturur. |
| `-Path` | Grubun oluşturulacağı OU konumunu belirtir. |

### **📌 Security ve Global Ne Anlama Geliyor?**

**Security (Güvenlik Grubu)**

- Kullanıcılara dosya, klasör ve diğer kaynaklar için erişim yetkisi vermekte kullanılır.
- Grubun oluşturulması tek başına yetki vermez; ilgili kaynağın izinlerine eklenmesi gerekir.

**Global (Genel Kapsamlı Grup)**

- Genellikle aynı domain'deki kullanıcıları departmanlarına göre gruplandırmak için kullanılır.
- Üyeleri kendi domain'inden alabilir.
- Uygun güven ilişkilerinde başka domain'lerdeki kaynaklara da yetkilendirilebilir.

---

---

### **🛠️ Grup Üyesi Ekleme ve Kontrol Etme**

**Gruba kullanıcı eklemek:**

```powershell
Add-ADGroupMember -Identity "Engineers" -Members "b.alkan"
```

`b.alkan` kullanıcısını Engineers grubuna ekler.

**Grup üyelerini görüntülemek:**

```powershell
Get-ADGroupMember -Identity "Engineers"
```

**Grup özelliklerini görüntülemek:**

```powershell
Get-ADGroup -Identity "Engineers"
```

---

⬅️ [Önceki Ders: Active Directory Kullanıcı Sorgulamaları](18-ad-kullanici-sorgulama.md) | 🏠 [Ana Sayfa](../README.md) | [Sonraki Ders: Bilgisayarı Domain'e Dahil Etme (Add-Computer)](20-domain-join-add-computer.md) ➡️
