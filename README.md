# Gur Code — CLI & Masaüstü Uygulaması

**Gur Code**, [Gur AI](https://gur.chat) için geliştirilmiş resmi terminal (CLI) ve masaüstü kodlama çalışma ortamıdır.

Bu depo yalnızca **resmi kurulum paketleri (Releases)**, **dokümantasyon** ve **hata bildirimi / özellik talepleri (Issues)** içindir.

---

## Hızlı Kurulum — Gur Code CLI

### macOS & Linux
```bash
curl -fsSL https://raw.githubusercontent.com/zulfumirza/gur-code-releases/main/install | bash
```

### Windows (PowerShell)
```powershell
irm https://raw.githubusercontent.com/zulfumirza/gur-code-releases/main/install.ps1 | iex
```

### İlk Çalıştırma
Kurulum tamamlandığında **`gur`** otomatik olarak başlar ve 3 adımlı ilk kurulum sihirbazı (tema, yazı stili ve Gur AI aboneliği / API anahtarı) açılır. Sonraki tüm kullanımlarda terminalde sadece:
```bash
gur
```
yazmanız yeterlidir. Ayarları istediğiniz zaman `gur setup` komutuyla değiştirebilirsiniz.

---

## İndirme — Gur Code Desktop

En güncel kurulum paketlerini [Releases](https://github.com/zulfumirza/gur-code-releases/releases/latest) sayfasından indirebilirsiniz:

| Platform | Kurulum Dosyası |
|---|---|
| **macOS (Apple Silicon M1–M4)** | `GurCode-<version>-mac-arm64.dmg` |
| **macOS (Intel)** | `GurCode-<version>-mac-x64.dmg` |
| **Windows (x64)** | `GurCode-<version>-win-x64.exe` |
| **Linux (Ubuntu/Debian x64)** | `GurCode-<version>-linux-x64.deb` |

> **macOS İlk Açılış Notu:** Uygulama henüz Apple Developer ile imzalanmadıysa ilk açılışta sağ tıklayıp **Aç (Open)** seçin veya terminalde:
> ```bash
> xattr -cr "/Applications/Gur Code.app"
> ```

---

## Dokümantasyon & Destek

- [Hızlı Başlangıç ve API Anahtarı Kurulumu](./docs/quickstart.md)
- [Hata Bildir / Özellik İste (Issues)](https://github.com/zulfumirza/gur-code-releases/issues)
- [Üçüncü Parti Açık Kaynak Lisansları](./THIRD_PARTY_NOTICES.md)
- Web: [https://gur.chat](https://gur.chat)
