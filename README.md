# Taşeron Hakediş Takip Sistemi

Bu repo, taşeron hakediş süreçlerini uçtan uca yönetmek için temel bir kurulum şablonu ve başlangıç dokümantasyonu sağlar. Amaç; iş kalemleri, hakediş dönemleri, onay süreçleri ve ödemelerin tek bir kaynaktan izlenmesidir.

## Hedefler
- Taşeron sözleşmeleri ve iş kalemlerini merkezi olarak yönetmek.
- Hakediş dönemlerine göre gerçekleşen imalat/iş miktarlarını kaydetmek.
- Kontrol–onay–ödeme adımlarını izlenebilir hale getirmek.
- Kesinti/teminat gibi kalemleri şeffaf şekilde raporlamak.

## Temel Modüller
1. **Sözleşme & Taşeron Yönetimi**
   - Taşeron kartı
   - Sözleşme bilgileri (başlangıç/bitiş, toplam bedel, teminat)
2. **İş Kalemleri**
   - Birim fiyatlı kalemler
   - Birim, keşif miktarı
3. **Hakediş Dönemleri**
   - Dönem açılış/kapanış
   - Dönem bazlı gerçekleşen miktarlar
4. **Onay Akışı**
   - Kontrol mühendisi, şantiye şefi, finans gibi adımlar
5. **Ödeme & Kesinti Takibi**
   - Ödeme planı
   - Avans, stopaj, teminat kesintileri

## Önerilen Akış
1. Taşeron ve sözleşme oluşturulur.
2. Sözleşmeye bağlı iş kalemleri tanımlanır.
3. Hakediş dönemi açılır.
4. Dönem içerisinde gerçekleşen miktarlar girilir.
5. Onay akışı tamamlanır.
6. Kesintiler uygulanır ve ödeme kaydı oluşturulur.

## MVP Kapsamı (Öneri)
- Taşeron + Sözleşme CRUD
- İş kalemi CRUD
- Hakediş dönemi açma/kapama
- Gerçekleşen miktar girişi
- Otomatik hakediş hesaplama (miktar x birim fiyat)
- Basit onay akışı (2 adım)
- PDF/Excel çıktı

## Başlangıç Veri Modeli
Detaylı şema için `db/schema.sql` dosyasına bakın.

## Teknoloji Önerisi (İsteğe Bağlı)
- Backend: Node.js (NestJS) veya Python (Django)
- DB: PostgreSQL
- Frontend: React + MUI
- Kimlik doğrulama: JWT + RBAC

## Sonraki Adımlar
- Gerçek ihtiyaçları netleştirmek için örnek senaryolar toplayın.
- Yetki matrisi çıkarın.
- Rapor çıktıları için standart format belirleyin.

---
Sorularınızı ve önceliklerinizi paylaşırsanız, teknik kurulum ve detaylı planı birlikte netleştirebiliriz.
