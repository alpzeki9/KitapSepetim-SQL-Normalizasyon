CREATE TABLE Kampanyalar (
    KampanyaKodu NVARCHAR(20) PRIMARY KEY,
    KampanyaIndirim INT NOT NULL
);

CREATE TABLE Musteriler (
    MusteriID INT PRIMARY KEY IDENTITY(1,1),
    MusteriAdi NVARCHAR(100) NOT NULL,
    MustAdres NVARCHAR(250),
    MustTelefon1 VARCHAR(20),
    MustTelefon2 VARCHAR(20),
    MustTelefon3 VARCHAR(20)
);

CREATE TABLE Kitaplar (
    KitapID INT PRIMARY KEY IDENTITY(100,1),
    KitapAdi NVARCHAR(150) NOT NULL,
    YazarAdi NVARCHAR(100),
    Kategori NVARCHAR(50),
    BirimFiyat DECIMAL(18, 2)
);

CREATE TABLE Siparisler (
    SiparisID VARCHAR(20) PRIMARY KEY,
    MusteriID INT,
    KampanyaKodu NVARCHAR(20),
    SiparisTarihi DATETIME DEFAULT GETDATE(),
    OdemeTuru NVARCHAR(50),
    KargoFirma NVARCHAR(50),
    KargoTakipNo VARCHAR(50),
    TeslimDurumu NVARCHAR(50),
    FOREIGN KEY (MusteriID) REFERENCES Musteriler(MusteriID),
    FOREIGN KEY (KampanyaKodu) REFERENCES Kampanyalar(KampanyaKodu)
);

CREATE TABLE SiparisDetay (
    DetayID INT PRIMARY KEY IDENTITY(1,1),
    SiparisID VARCHAR(20),
    KitapID INT,
    Adet INT DEFAULT 1,
    ToplamTutar DECIMAL(18, 2),
    YorumMetni NVARCHAR(MAX),
    YorumPuani TINYINT,
    FOREIGN KEY (SiparisID) REFERENCES Siparisler(SiparisID),
    FOREIGN KEY (KitapID) REFERENCES Kitaplar(KitapID)
);