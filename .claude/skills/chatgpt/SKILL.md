---
name: chatgpt
description: Kullanıcının OpenAI ChatGPT modellerine resmî Codex CLI (`codex`) üzerinden, kendi ChatGPT hesabıyla soru sordurmasını sağlar. Kullanıcı "ChatGPT'ye sor", "GPT'ye sor", "Codex'e sor", "ChatGPT ne diyor", "OpenAI'dan ikinci görüş al" dediğinde veya bir işin ChatGPT ile yapılmasını istediğinde kullan. Kurulum, cihaz koduyla giriş, model seçimi ve çıktının aktarılmasını kapsar.
---

# ChatGPT (Codex CLI üzerinden)

Erişim yolu OpenAI'ın resmî Codex CLI'ıdır (`@openai/codex`, npm). Kullanıcının
ChatGPT hesabıyla (API anahtarı değil) çalışır. Yardımcı betikler:
`S=<repo>/.claude/skills/chatgpt/scripts` (mutlak yol ver).

## 1. Hazırlık (her oturumda bir kez)

```bash
bash "$S/check.sh"
```

- `READY` → 3. adım.
- `NOT_INSTALLED` → `npm install -g @openai/codex` çalıştır, sonra tekrar `check.sh`.
- `NOT_LOGGED_IN` → 2. adım.

Ağ: `auth.openai.com`, `chatgpt.com`, `api.openai.com` gerekir; `sunu-` bulut
ortamında izinlidir. Proxy reddi görürsen oturum başka ortamda açılmıştır:
kullanıcıya söyle. `ab.chatgpt.com` ve `*.oaiusercontent.com` reddleri sohbeti
etkilemez, yok say.

## 2. Giriş (cihaz kodu, tarayıcısız)

Giriş bilgisi konteynerde (`~/.codex`) durur, oturum bitince silinir; her yeni
oturumda yeniden gerekir. Token'ı ortam ayarlarına koyma (düz metin saklanır,
tüm ChatGPT hesabına erişim verir).

```bash
bash "$S/login_start.sh"   # adres + tek kullanımlık kod yazdırır, arka planda bekler
```

Kullanıcıya adresi (`https://auth.openai.com/codex/device`) ve kodu ver: tarayıcıda
açıp ChatGPT hesabıyla giriş yapsın, kodu girsin, sonra "tamam" yazsın. Sohbete bir
şey yapıştırması gerekmez. Kod 15 dakikada geçersizleşir. Kullanıcı "tamam" deyince
`check.sh` → `READY` görmeden devam etme; değilse `login_start.sh`'yi yeniden çalıştır.

## 3. Soru sorma

```bash
bash "$S/ask.sh" [-m MODEL] [-t SANIYE] [-d DIZIN] [-i GORSEL] "istem"
bash "$S/ask.sh" < /path/to/prompt.txt      # uzun istem stdin'den
```

- Model verilmezse hesabın varsayılanı kullanılır. Kullanıcı belirli bir model
  isterse `-m` ile ver; model adını bellekten uydurma, kullanıcının yazdığını kullan.
  Geçersizse hata metnini aynen aktar.
- `-t` zaman sınırı (varsayılan 300 sn). `-i` görsel ekler (tekrarlanabilir).
- `-d DIZIN`: dosya okuması gerekiyorsa o dizini salt-okunur erişime ekler.
  Verilmezse boş geçici dizinde çalışır; depoya erişemez.
- Sandbox her zaman `read-only`. Codex'in dosya yazması/komut çalıştırması
  gerekiyorsa önce kullanıcıya sor; onaysız `workspace-write` veya
  `danger-full-access` kullanma.
- Codex bu sohbeti görmez: gereken bağlamı istemin içine koy.
- `ask.sh` yalnızca son cevabı yazdırır; tam kayıt stderr'dedir.

## 4. Çıktıyı aktarma

- Cevabı **değiştirmeden**, "ChatGPT (Codex) cevabı:" etiketiyle ver; kendi
  yorumunu ayrı başlıkta yaz.
- Olgusal iddialar (sayı, atıf, doz, kılavuz) **doğrulanmamış** kabul edilir:
  load-bearing olanları kaynakla kontrol et ya da `[doğrulanmalı]` koy. İki modelin
  (ör. ChatGPT + Gemini) aynı şeyi söylemesi doğruluk kanıtı değildir.
- Hasta kimlik bilgisi (ad, TC, dosya no, doğum tarihi) içeren istemi göndermeden
  önce çıkar veya kullanıcıya sor.

## Sorun giderme

- `bubblewrap` uyarısı zararsız (paketli sürümü kullanır).
- Kota/limit hatası: metni aynen aktar; ChatGPT planının sınırı olabilir.
- Oturum kayıtları: `~/.codex/sessions/`.
