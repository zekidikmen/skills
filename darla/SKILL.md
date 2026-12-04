---
name: darla
description: 'Darlama seansı: açık kararları tur tur sor, tasarım ağacını oturt, tek parça brief ile bitir. Başka bir ajan brief''ten doğrudan çalışabilmeli.'
---

Ortak bir anlayışa varana dek amansızca mülakat yap; sonra bu anlayışı tek bir uygulanabilir briefe dönüştür.

Görevin ana yönü veya kök kararı henüz seçilmemişse ("ne yapalım, A mı B mi?" belirsizse), darlamaya başlamadan önce kullanıcıya sor: *"Ana yön henüz açık; önce `netle` ile yön seçelim mi, yoksa burada darlamaya başlayalım mı?"* Otomatik tetikleme; kullanıcı seçerse `netle` akışına geç, aksi halde doğrudan darlamaya başla.

## Faz 1 — Netleştirmeyi sorgula

Görevi bir tasarım ağacı olarak haritala. Ağaçla tur tur çalış.

- Netleştirme, önkoşulu yerleşmiş açık her karardır.
- Netleştirmenin tamamını tek turda sor: her soruyu numaralandır, önerdiğin cevabı ver.
- Soruları mümkünse ortamın etkileşimli soru aracıyla sor (`AskUserQuestion`, `elicitation` vb.):
  - Soru tek cümle, somut.
  - 2–4 birbirini dışlayan, somut seçenek; önerilen seçeneği ilk sırada ver, etiket sonuna `(Rec.)` ekle ve pratik tradeoff'unu açıkla.
  - Birden fazla cevap doğru olabiliyorsa çoklu seçimi tercih et.
  - Araç tek çağrıda soru sayısını veya çoklu seçimi sınırlıyorsa, karar ağacını ilerletmeden aynı cepheyi ardışık formlara böl.
  - Yalnızca araç yoksa (headless, API, düz sohbet) ya da çağrı başarısız olursa aynı formatı düz metinle (`1.`, `A–D`, ilk sırada `(Rec.)`) ver ve bekle.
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
