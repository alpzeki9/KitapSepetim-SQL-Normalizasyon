# 📚 KitapSepetim - Veritabanı Normalizasyon Projesi

Bu proje, bir e-ticaret senaryosu için hazırlanmış ilişkisel veritabanı (RDBMS) tasarımını içerir. Ham veri seti analiz edilerek **3. Normal Form (3NF)** standartlarına uygun hale getirilmiş ve MS SQL Server için T-SQL kodları yazılmıştır.

## 🎯 Proje Hakkında
Projenin temel amacı, veri tekrarını önleyen, ölçeklenebilir ve veri bütünlüğünü koruyan bir mimari oluşturmaktır. Karmaşık sipariş verileri parçalanarak anlamlı tablolara dönüştürülmüştür.

## 🗂 Veritabanı Mimarisi
Proje aşağıdaki 5 ana tablodan oluşmaktadır:

1.  **Musteriler:** Müşteri kimlik, adres ve iletişim bilgileri.
2.  **Kitaplar:** Kitap, yazar, kategori ve birim fiyat bilgileri.
3.  **Kampanyalar:** İndirim kodları ve oranları.
4.  **Siparisler:** Siparişin tarihi, kargo ve ödeme gibi başlık bilgileri.
5.  **SiparisDetay:** Sipariş edilen ürünler, adetler ve kullanıcı yorumlarını içeren detay tablosu (Çoka-çok ilişki).

## 🚀 Kurulum ve Kullanım

1.  Bu repodaki `KitapSepetim.sql` dosyasını indirin.
2.  **SQL Server Management Studio (SSMS)** uygulamasını açın.
3.  `New Query` butonuna tıklayın.
4.  Dosya içeriğini yapıştırın ve **Execute (F5)** tuşuna basarak tabloları oluşturun.