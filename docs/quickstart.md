# Gur Code Hızlı Başlangıç Rehberi

## 1. Gur AI API Anahtarı Oluşturma

1. [gur.chat](https://gur.chat) hesabınıza giriş yapın.
2. **Ayarlar → Gur Code** bölümünü açın.
3. **Yeni Anahtar Oluştur** seçeneğiyle kişisel `GUR_CODE_API_KEY` anahtarınızı oluşturun.

---

## 2. Gur Code CLI Kullanımı

### Kurulum
- **macOS / Linux:**
  ```bash
  curl -fsSL https://raw.githubusercontent.com/zulfumirza/gur-code-releases/main/install | bash
  ```
- **Windows (PowerShell):**
  ```powershell
  irm https://raw.githubusercontent.com/zulfumirza/gur-code-releases/main/install.ps1 | iex
  ```

### Çalıştırma & İlk Kurulum
Kurulum tamamlanınca **`gur`** otomatik olarak açılır ve şunları sorar:
1. **Tema** (Gur Dark, Gur Light, Tokyo Night, Catppuccin, Vercel, Dracula, Nord, Gruvbox)
2. **Yazı & Başlık Stili** (Modern, Geniş Display, Teknik Terminal, Minimal)
3. **Bağlantı Yöntemi** (Gur AI aboneliği ile `gur.chat` bağlantısı veya kendi OpenAI / Anthropic / Gemini / özel API anahtarınız)

Sonraki tüm açılışlarda terminalde yalnızca `gur` yazmanız yeterlidir. Kurulum sihirbazını yeniden açmak için:
```bash
gur setup
```

İsteğe bağlı ortam değişkenleri:
- `GUR_CODE_API_KEY`: Gur AI API anahtarınız (kurulumda kaydedilen anahtarı geçici olarak geçersiz kılar).
- `GUR_CODE_URL`: Özel sunucu adresi (varsayılan: `https://gur.chat`).

### Güncelleme
```bash
gur upgrade
```

---

## 3. Gur Code Desktop Kullanımı

1. [Releases](https://github.com/zulfumirza/gur-code-releases/releases/latest) sayfasından işletim sisteminize uygun kurulum dosyasını (`.dmg`, `.exe` veya `.deb`) indirin ve kurun.
2. Uygulamayı açıp **Ayarlar → Modeller → Model Ekle** bölümüne gidin.
3. Listenin en üstündeki **Gur AI (gur.chat)** seçeneğini seçin (`https://gur.chat/api/code-client/v1` önceden tanımlıdır).
4. API anahtarınızı yapıştırıp `gur-coder` modelini seçerek sohbete ve kodlamaya başlayın.

---

## 4. Sorun Giderme

- **macOS "hasarlı / doğrulanamıyor" uyarısı:**
  ```bash
  xattr -cr "/Applications/Gur Code.app"
  ```
- **Windows SmartScreen uyarısı:** "Ek bilgi" → "Yine de çalıştır" adımlarını kullanın.
- **Sorun bildirimi:** [Yeni Issue Aç](https://github.com/zulfumirza/gur-code-releases/issues/new/choose)
