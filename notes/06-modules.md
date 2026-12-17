# PowerShell – Modules

### **🧠 Benzetme**

> Bir tamircinin elektrik, motor ve lastik işleri için farklı alet çantaları vardır. PowerShell modülleri de belirli işleri yapabilmek için gerekli komutları içeren alet çantaları gibidir.

### **📌 Ne?**

- **Module (Modül):** PowerShell'e yeni komutlar ve işlevler kazandıran yazılım paketidir.
- Modüller içerisinde **Cmdlet, Function ve Alias** gibi bileşenler bulunabilir.
- Her modül belirli bir yönetim ihtiyacına yönelik araçlar sunar.

### **⚙️ Neden Kullanılır?**

- PowerShell'in mevcut yeteneklerini genişletmek.
- Active Directory, DNS ve DHCP gibi sistemleri PowerShell üzerinden yönetmek.
- İhtiyaç duyulan yönetim komutlarını modüller halinde düzenlemek.

### **💡 IT Support / Specialist Örnekleri**

| Modül | Görevi |
| --- | --- |
| `ActiveDirectory` | AD kullanıcılarını ve gruplarını yönetir. |
| `DnsServer` | DNS sunucusunu yönetir. |
| `DhcpServer` | DHCP yapılandırmasını yönetir. |
| `Microsoft.PowerShell.Management` | Servis ve sistem yönetimi komutlarını içerir. |

### **🛠️ Önemli PowerShell Komutları**

**1. Bilgisayardaki kullanılabilir modülleri listeleme:**

```powershell
Get-Module -ListAvailable
```

**2. Active Directory modülünü yükleme:**

```powershell
Import-Module ActiveDirectory
```

Modül kuruluysa mevcut PowerShell oturumuna yükler.

**3. Modülün içerdiği komutları görüntüleme:**

```powershell
Get-Command -Module ActiveDirectory
```

**4. Active Directory kullanıcılarını listeleme:**

```powershell
Get-ADUser -Filter *
```

Bu komut, Active Directory modülü ve uygun domain erişimiyle çalışır.

### **⚠️ Kritik Bilgiler**

- Her modül bilgisayarda varsayılan olarak kurulu değildir.
- Örneğin `ActiveDirectory` modülü, Windows Server'da ilgili yönetim araçları veya istemci bilgisayarda RSAT ile yüklenebilir.
- Windows PowerShell 5.1, kullanılabilir modülleri gerektiğinde otomatik yükleyebilir. Her zaman `Import-Module` yazmak zorunlu değildir.
- **Modül yüklemek, sunucu rolü kurmak anlamına gelmez.** Active Directory modülünü yüklemek bilgisayarı Domain Controller yapmaz.

---

⬅️ [Önceki Ders: Aliases (Takma Adlar)](05-aliases.md) | 🏠 [Ana Sayfa](../README.md) | [Sonraki Ders: Get-Member](07-get-member.md) ➡️
