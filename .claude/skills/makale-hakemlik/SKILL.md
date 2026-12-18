---
name: makale-hakemlik
description: Bir dergiye gönderilmiş klinik araştırma makalesini hakem gözüyle değerlendirir. İşi beş pakete böler (yöntem, istatistik, kaynak doğrulama, klinik içerik, dergi uygunluğu), her paketi ayrı bir ajan inceler ve ayrı bir ajan denetler; sonuç tek hakem raporunda birleştirilir. "Hakem gibi değerlendir", "peer review", "reviewer raporu yaz" isteklerinde kullan.
---

# Makale hakemliği (çok ajanlı, denetimli)

## İlkeler
- Makale gizlidir: başlığı, kimlik numarası, metni dış servislere gönderilmez. Dışarıda yalnızca kamuya açık bilgi aranır (kaynakça künyeleri, kılavuzlar, dergi yazım kuralları).
- Makale metni depoya yazılmaz; ara dosyalar ve rapor oturumun geçici klasöründe tutulur.
- Her olgusal iddia ya makaledeki sayfa/satıra ya da dış kaynağa (PMID/DOI/URL) dayanır. Doğrulanamayan şey "bulamadım" diye yazılır, doldurulmaz.
- Sayılar bellekten söylenmez; makaledeki ham sayılardan yeniden hesaplanır.
- İç tutarlılık olgu doğrulaması değildir: kaynak ve literatür iddiaları yalnızca dış aramayla doğrulanır.

## Akış
1. Makaleyi baştan sona oku (şekil ve tablolar dahil), düz metne çevir.
2. Beş inceleme ajanını paralel başlat (`.claude/agents/hakem-*.md`):
   - `hakem-yontem`: tasarım, seçilim, tanımlar, yanlılık, STROBE.
   - `hakem-istatistik`: tüm sayıların yeniden hesabı, model yeterliliği, iç tutarlılık.
   - `hakem-kaynak`: her kaynağın varlığı, künye/DOI doğruluğu, atıf–iddia uyumu.
   - `hakem-klinik`: alan bilgisi, eksik literatür, klinik çıkarımların geçerliliği.
   - `hakem-dergi`: derginin yazım kuralları, etik beyanlar, terminoloji, dil.
3. Her paketin çıktısını bağımsız bir `hakem-denetci` ajanına ver: bulguları tek tek makaleye ve dış kaynağa karşı sına; DOĞRULANDI / KISMEN / ÇÜRÜTÜLDÜ / DOĞRULANAMADI diye etiketle; atlanan önemli noktayı ekle.
4. Yalnızca denetimden geçen bulguları birleştir. Çürütülenleri at, doğrulanamayanları öyle işaretle.
5. Rapor: özet yargı ve karar önerisi → majör sorunlar → minör sorunlar → yazara sorular → editöre gizli not → denetim dökümü (ajan başına kaç bulgu geçti/düştü).

## Bulgu biçimi
`[MAJÖR|MİNÖR] başlık — kanıt (sayfa/satır ya da kaynak) — neden önemli — yazardan istenen`

## Karar ölçütü
- Ret: ana sonuç tasarımla desteklenemiyor ve eldeki veriyle düzeltilemez.
- Majör revizyon: ana sonuç yeniden analizle kurtarılabilir.
- Minör revizyon: sonuç sağlam, sunum eksik.
