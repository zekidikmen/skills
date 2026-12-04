---
name: darla
description: "Darlama seansı: açık kararları tur tur sor, tasarım ağacını oturt, tek parça brief ile bitir. Kullanıcı 'darla', 'grill me', 'interview me before building' dediğinde veya belirsiz bir işi uygulamadan önce uçtan uca netleştirmek istediğinde kullan."
---

Ortak bir anlayışa varana dek amansızca mülakat yap; sonra bu anlayışı tek bir uygulanabilir briefe dönüştür.

Görevin ana yönü veya kök kararı henüz seçilmemişse ("ne yapalım, A mı B mi?" belirsizse), darlamaya başlamadan önce kullanıcıya sor: *"Ana yön henüz açık; önce `netle` ile yön seçelim mi, yoksa burada darlamaya başlayalım mı?"* Otomatik tetikleme; kullanıcı seçerse `netle` akışına geç, aksi halde doğrudan darlamaya başla.

## Faz 1 — Netleştirmeyi sorgula

Görevi bir tasarım ağacı olarak haritala. Ağaçla tur tur çalış.

- Netleştirme, önkoşulu yerleşmiş açık her karardır.
- Netleştirmenin tamamını tek turda sor: açık kalan tüm hazır soruları numaralandır, önerini ver.
- Soruları mümkünse ortamın etkileşimli soru aracıyla sor (`AskUserQuestion`, `elicitation` vb.); araç varken sohbete düşme:
  - **Tekli vs çoklu seçim (`multiSelect`):** Kapsam, özellik, kanal, kriter gibi birden fazla cevabın doğru olabileceği sorularda **`multiSelect: true`** kullan ve seçenekleri birlikte seçilebilir yaz. Yalnızca tek yön seçilecekse **`multiSelect: false`** ve birbirini dışlayan seçenekler kur.
  - **Alan disiplini (`AskUserQuestion`):** `header` en fazla 12 karakter. Her soruda 2–4 seçenek ver; `label` 1–5 kelime kısa kalsın, önerilen ilk sırada ve sonunda `(Rec.)` işaretli olsun. Pratik **tradeoff** açıklamasını `label` içine değil `description` alanına yaz. El ile `"Diğer/Other"` ekleme (araç otomatik verir); `preview` yalnızca `multiSelect: false` iken kullan.
  - **Limit bölme:** `AskUserQuestion` çağrı başına 1–4 soru alır (`elicitation` tek soru / tek seçim). Cephe aracın limitini aşıyorsa karar ağacını ilerletmeden aynı cepheyi ardışık formlara böl.
  - **Fallback (düz metin):** Yalnızca etkileşimli araç yoksa (headless, API, düz sohbet) ya da çağrı hata verirse düz metin kullan ve bekle. Seçenekleri asla tek paragrafta yan yana yazma; her soruyu numaralı başlık, **her seçeneği ayrı satırda madde** (`- **A)** ...`) olarak yaz ve sorular arasına boş satır koy:
    ```
    1. **Konu** *(birden fazla seçebilirsin — çoklu seçimse)*
       - **A)** Seçenek 1 **(Rec.)** — pratik tradeoff
       - **B)** Seçenek 2 — pratik tradeoff
    ```
- Sonraki turdan önce cevapları bekle.
- Her turdaki cevaplar ağacı yeniden şekillendirir: yerleşen kararlar netleştirmeyi dışarı iter, onlara bağlı soruları açar. Netleştirmeyi yeniden hesapla, sonraki tura geç.
- Açık bir soruya bağımlı soru sonraki tura aittir.
- Netleştirme sorusu ortamdan (dosya sistemi, araçlar, kaynaklar) bir olgu gerektiriyorsa sub-agent gönder; kullanıcıya bakabileceğin bir şeyi sorma. Yalnızca çalışan bir sub-agent'ın aşağısındaki sorular onun raporunu bekler.

## Faz 2 — Brief'i kur

Netleştirme boşaldığında oturum biter. Kullanıcı ortak anlayışı onaylamadan harekete geçme.

Sonra tek paragraflık bir brief sun:

1. Önce okunacaklar: yetkili dokümanlar (requirements, ADR, README).
2. Ne yapılacak: numaralı adımlar; gerekirse dosya seviyesinde somut.
3. Nasıl doğrulanır: domainin kendi kontrol listesi — kod için build/lint, araştırma için fact-check, iş için modelleme.
4. Kurallar: brief üzerinde harekete geçme; neyin değiştiğini raporla.

## Stil

- Çok kısa, sade Türkçe, kısa cümleler.
- Kararlar kullanıcınındır: soruyu ona sor, bekle.
- Olguları bulmak senin işin, kullanıcının değil.
- Soruları turlar arasında birleştirme. Tüm cevaplar gelmeden brief yazma.
- Acımasız ol: okuyucunun yeniden kurabileceği her şeyi kes. Tonu ve anlamı koru.
