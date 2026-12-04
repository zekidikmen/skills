---
name: netle
description: "Karar verme ve yön seçimi seansı (~%80 netlikte durur). Kullanıcı 'netle', 'hangisini seçeyim', 'help me decide', 'compare', 'prioritize', 'recommend' dediğinde veya hedefler, kısıtlar, risk toleransı, yetki ya da önkoşullar belirsizken kullan; salt olgu sorularını ve tamamen onaylanmış işleri atla."
---

# Netle

Önemli ama bulanık bir seçimi karar vermeye hazır bir konuşmaya dönüştür. Önemli belirsizliği koru; çözülebilen belirsizliği temizle.

## Karar grafiğini kur

- Ajanın bulabileceği olguları, yalnızca kullanıcının verebileceği yargılardan ayır. Erişilebilir olguları kullanıcıya sormak yerine araştır.
- Kararlar arasındaki bağımlılıkları belirle. Bir soru, ancak yanıtlanması çözülmemiş bir önkoşul hakkında tahmin yürütmeyi gerektirmiyorsa hazırdır.
- Hazır olan her soruyu mevcut cephe say. Alt soruları önkoşulları yerleşene kadar beklet.

## Turu çalıştır

1. Herhangi bir dalın derinine inmeden önce mevcut cephenin tamamını sor.
2. Soruları mümkünse ortamın etkileşimli soru aracıyla sor (`AskUserQuestion`, `elicitation` vb.); araç varken sohbetle sessizce değiştirme. `AskUserQuestion` çağrı başına 1–4 soru alır (`elicitation` tek soru / tek seçim); cephe aracın limitini aşarsa grafiği ilerletmeden ardışık formlara böl.
   - **Fallback (düz metin):** Yalnızca araç yoksa ya da çağrı hata verirse düz metin kullan ve bekle. Seçenekleri asla tek paragrafta yan yana yazma; her soruyu numaralı başlık, **her seçeneği ayrı satırda madde** (`- **A)** ...`) olarak yaz ve sorular arasına boş satır koy:
     ```
     1. **Konu** *(birden fazla seçebilirsin — çoklu seçimse)*
        - **A)** Seçenek 1 **(Rec.)** — pratik tradeoff
        - **B)** Seçenek 2 — pratik tradeoff
     ```
3. **Seçim tipi ve kart alanları:**
   - Birden fazla yanıt geçerliyse (kapsam, kanal, kriter vb.) **`multiSelect: true`** kullan ve seçenekleri birlikte seçilebilir kur; yalnızca tek yön seçilecekse **`multiSelect: false`** ve birbirini dışlayan seçenekler kur.
   - Her soruda 2–4 somut seçenek ver (`AskUserQuestion` için `header` ≤ 12 karakter; `label` 1–5 kelime).
   - **Zorunlu `(Rec.)`:** Her soruda önerilen veya bağlama göre en makul varsayılan seçeneği **ilk sıraya** koy ve `label` sonuna mutlaka `(Rec.)` ekle. Pratik **tradeoff** açıklamasını `label` içine değil `description` alanına yaz.
   - El ile `"Diğer/Other"` ekleme (araç otomatik verir); `preview` yalnızca `multiSelect: false` iken kullan.
4. Kullanıcı yanıtladıktan sonra grafiği güncelle, hangi dalların artık açıldığını belirt ve netliği yeniden değerlendir.

Süreç onayını, o onaya bağlı sorularla birleştirme. Bağımlı kararları sıradan bir ankete dönüştürüp düzleştirme.

## İşlevsel netlikte dur

Keşfi yaklaşık %80 netlikte bitir: önde giden yönün sabitlendiği ve kalan belirsizliğin ana seçimi değil uygulama ayrıntılarını veya geri dönüş koşullarını değiştirdiği noktada.

Katı bir rapor şablonu dayatmak yerine sohbet diliyle kapat. Önde giden öneriyi söyle, neden öne geçtiğini açıkla ve çözülmemiş %20'yi sonuçlarıyla birlikte açık seçenekler olarak sun. Ardından sonraki adım planını öner ve harekete geçmeden önce açık onay bekle.

Kalan bir yanıt öneriyi tersine çevirebilecek, kabul edilebilir riski değiştirebilecek veya planı geçersiz kılabilecekse mülakata devam et.

## Korumalar

- Sayısal güven oranı uydurma; neyin yerleştiğini ve seçimi hâlâ neyin değiştirebileceğini açıkla.
- Kullanıcı adına kişisel değer, risk toleransı veya yetki kararı verme.
- Onay gelmeden uygulama adımı atma, çıktı üretme veya harici aksiyon tetikleme.
- Düşük riskli veya zaten netleşmiş işlere gereksiz tören ekleme.

## Kısa örnek

"Yönetilen kimlik doğrulama mı, kendi sunucumuz mu?" kararında lansman zamanı, yazılı uyumluluk taahhütleri ve operasyon kapasitesi hazır sorular olabilir. Bu yanıtlar bilinene kadar sağlayıcı (vendor) seçimi kilitli kalır. Barındırma yönü netleştiğinde sağlayıcı seçimi ve geçiş ayrıntılarını kalan seçenekler olarak aç.
