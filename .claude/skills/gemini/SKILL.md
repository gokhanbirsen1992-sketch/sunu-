---
name: gemini
description: Kullanıcının Google Gemini modellerine (Gemini 4 Neon / Carbon / Hydrogen) Antigravity CLI (`agy`) üzerinden soru sordurmasını sağlar. Kullanıcı "Gemini'ye sor", "Gemini kullan", "Neon'a yaz", "Gemini ne diyor", "ikinci görüş al (Gemini)" gibi bir şey dediğinde veya bir işin Gemini ile yapılmasını istediğinde kullan. Kurulum, Google girişi, model seçimi ve çıktının aktarılmasını kapsar.
---

# Gemini (Antigravity CLI üzerinden)

Gemini'ye erişim yolu Google'ın resmî Antigravity CLI'ı `agy`'dir. Kullanıcının
Google AI Pro hesabıyla çalışır. Yardımcı betikler bu klasörün `scripts/` alt
klasöründedir; yolları her zaman mutlak ver:
`S=<repo>/.claude/skills/gemini/scripts`.

## 1. Hazırlık (her oturumda bir kez)

```bash
bash "$S/check.sh"
```

Çıktıya göre:
- `READY` → 3. adıma geç.
- `NOT_INSTALLED` → `curl -fsSL https://antigravity.google/cli/install.sh | bash`
  çalıştır. Ağ hatası alırsan (`antigravity.google` veya `…run.app` reddedildi)
  oturum `sunu-` ortamında açılmamış demektir: kullanıcıya söyle, kendin ağ
  ayarlarını genişletmeye çalışma.
- `NOT_LOGGED_IN` → 2. adım.

## 2. Google girişi (tarayıcısız)

Giriş bilgisi konteynerde (`~/.gemini`) tutulur, oturum bitince silinir. Her yeni
oturumda yeniden gerekir. Bilerek kalıcı hale getirilmedi: ortam ayarları düz metin
olarak saklanır ve token tüm Google AI Pro hesabına erişim verir.

```bash
bash "$S/login_start.sh"     # giriş URL'sini yazdırır, arka planda kod bekler
```

Kullanıcıya URL'yi ver ve şunu söyle: tarayıcıda açıp giriş yapsın, yönlendirildiği
`antigravity.google/oauth-callback` sayfasındaki kodu (veya tam adresi) buraya
yapıştırsın. Kod tek kullanımlıktır, dakikalar içinde geçersizleşir ve yalnızca bu
konteynerdeki bekleyen işlemle birlikte çalışır. Kod gelince:

```bash
bash "$S/login_code.sh" '<KOD>'
```

`Signed in as …` görmeden devam etme. Kod süresi geçmişse `login_start.sh`'yi
yeniden çalıştır (yeni URL üretir).

## 3. Soru sorma

```bash
bash "$S/ask.sh" [-m MODEL] [-t SANIYE] [-d DIZIN] "istem"
# uzun istem: stdin'den ver
bash "$S/ask.sh" -m gemini-4-neon-high < /path/to/prompt.txt
```

- Varsayılan model: `gemini-4-neon-medium`. Kullanıcı "Neon" derse Neon ailesi;
  seviye belirtmezse `medium`. Zor akıl yürütme işinde `high`/`xhigh` öner.
  Güncel liste: `~/.local/bin/agy models` (model adlarını bellekten uydurma).
- `-t` zaman sınırı (varsayılan 300 sn).
- `-d DIZIN`: Gemini'nin dosya okuması gerekiyorsa o dizini çalışma alanına ekler.
  Verilmezse boş bir geçici dizinde çalışır, böylece depoya dokunamaz.
- `--dangerously-skip-permissions` KULLANMA. Gemini'nin dosya değiştirmesi
  gerekiyorsa önce kullanıcıya sor.
- İstemi Türkçe ya da kullanıcının istediği dilde gönder. Bağlam gerekiyorsa
  (dosya içeriği, soru metni) istemin içine koy; Gemini bu sohbeti görmez.

## 4. Çıktıyı aktarma

- Gemini'nin cevabını **değiştirmeden**, açıkça "Gemini 4 Neon (medium) cevabı:"
  gibi model etiketiyle ver. Kendi yorumunu ayrı başlık altında yaz.
- Gemini'nin olgusal iddiaları (sayı, atıf, doz, kılavuz önerisi) **doğrulanmamış**
  kabul edilir. Kullanıcı doğruluk önceliklidir: load-bearing iddiaları kaynakla
  kontrol et ya da `[doğrulanmalı]` etiketi koy. İki modelin aynı şeyi söylemesi
  doğruluk kanıtı değildir.
- Hasta verisi gönderme: istemde kimlik bilgisi (ad, TC, dosya no, doğum tarihi)
  varsa önce çıkar veya kullanıcıya sor.

## Sorun giderme

- Komut sessizce takılırsa: büyük olasılıkla giriş düşmüştür → `check.sh`.
- Log: `~/.gemini/antigravity-cli/log/` altındaki en yeni dosya.
- `lh3.googleusercontent.com` reddi (profil resmi) zararsızdır, yok say.
- Kota: `~/.local/bin/agy usage`.
