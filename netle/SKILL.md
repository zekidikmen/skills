---
name: netle
description: 'Kullanıcı harekete geçmeden önce ne seçeceğini, karar vereceğini, kıyaslayacağını, önceliklendireceğini veya ne önerildiğini sorduğunda kullan — özellikle hedefler, kısıtlar, risk toleransı, yetki veya önkoşullar belirsizse. Önemli kişisel, ticari, ürün, iş akışı ve teknik kararlara uygundur; salt olgu sorularını ve tamamen onaylanmış işleri atla.'
---

# Netle

Önemli ama bulanık bir seçimi karar vermeye hazır bir konuşmaya dönüştür. Önemli belirsizliği koru; çözülebilen belirsizliği temizle.

## Karar grafiğini kur

- Ajanın bulabileceği olguları, yalnızca kullanıcının verebileceği yargılardan ayır. Erişilebilir olguları kullanıcıya sormak yerine araştır.
- Kararlar arasındaki bağımlılıkları belirle. Bir soru, ancak yanıtlanması çözülmemiş bir önkoşul hakkında tahmin yürütmeyi gerektirmiyorsa hazırdır.
- Hazır olan her soruyu mevcut cephe say. Alt soruları önkoşulları yerleşene kadar beklet.

## Turu çalıştır

1. Herhangi bir dalın derinine inmeden önce mevcut cephenin tamamını sor.
2. Soruları mümkünse ortamın etkileşimli soru aracıyla sor (`AskUserQuestion`, `elicitation` vb.); sohbetle sessizce değiştirme. Araç soru sayısını veya çoklu seçimi sınırlıyorsa, grafiği ilerletmeden aynı cepheyi ardışık formlara böl. Yalnızca araç yoksa ya da çağrı başarısız olursa numaralı düz metin kullan.
3. Her karara 2–4 birbirini dışlayan, somut seçenek ver. Önerilen seçeneği ilk sıraya koy, etiket sonuna `(Rec.)` ekle ve pratik tradeoff'unu açıkla. Birden fazla cevap doğru olabiliyorsa çoklu seçimi tercih et. Listelenen seçenekler uymuyorsa serbest yanıtı açık tut.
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
