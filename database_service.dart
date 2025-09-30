import 'package:logger/logger.dart';
import 'package:mysql_utils/mysql_utils.dart';

class DatabaseService {
  late final MysqlUtils _db;
  var logger = Logger();

  Future<void> initialize() async {
    _db = MysqlUtils(
      settings: {
        'host': '192.168.1.200',
        'port': 3306,
        'user': 'bizyaz',
        'password': 'Bizyaz1234',
        'db': 'project',
        'secure': true,
        'maxConnections': 10,
        'prefix': '',
        'pool': true,
      },
      errorLog: (error) {
        logger.e('Veritabanı hatası: $error');
      },
      sqlLog: (sql) {
        logger.i('SQL sorgusu: $sql');
      },
      connectInit: (db1) async {
        logger.d('Bağlantı tamamlandı');
      },
    );
  }

  // Kategorileri veritabanından getirme fonksiyonu
  Future<List<Map<String, dynamic>>> getKategoriler() async {
    var result = await _db.query('SELECT * FROM kategoriler');
    return result.rows.map((row) => Map<String, dynamic>.from(row)).toList();
  }

  // Ürün ID'ye göre ürün detaylarını getirme fonksiyonu
  Future<Map<String, dynamic>> getUrunById(int urunId) async {
    try {
      var result = await _db.query(
        'SELECT urunler.*, kategoriler.kategori_ad '
        'FROM urunler '
        'JOIN kategoriler ON urunler.kategori_id = kategoriler.kategori_id '
        'WHERE urunler.urun_id = $urunId',
      );

      if (result.rows.isNotEmpty) {
        return Map<String, dynamic>.from(result.rows.first);
      } else {
        throw Exception('Ürün bulunamadı');
      }
    } catch (e) {
      logger.e('Hata: $e');
      throw Exception('Veritabanı hatası oluştu');
    }
  }

  // Sipariş ID'ye göre sipariş detaylarını getiren fonksiyon
  Future<List<Map<String, dynamic>>> getSiparisDetaylari(int siparisId) async {
    var result = await _db.query(
      'SELECT sd.detay_id, sd.siparis_id, sd.urun_id, u.urun_adi, sd.fiyat '
      'FROM siparis_detaylari sd '
      'JOIN urunler u ON sd.urun_id = u.urun_id '
      'WHERE sd.siparis_id = $siparisId'
    );
    return result.rows.map((row) => Map<String, dynamic>.from(row)).toList();
  }



  // Ürün ID'ye göre sipariş detaylarını getirme fonksiyonu
  Future<List<Map<String, dynamic>>> getSiparisDetaylariByUrunId(int urunId) async {
    var result = await _db.query('SELECT * FROM siparis_detaylari WHERE urun_id = $urunId');
    return result.rows.map((row) => Map<String, dynamic>.from(row)).toList();
  }

  // Yeni bir sipariş detayı ekleme fonksiyonu
  Future<void> insertSiparisDetayi(int urunId, String pisirmeSekli, String aciDurumu) async {
    try {
      await _db.query(
        'INSERT INTO siparis_detaylari (urun_id, pisirme_sekli, aci_durumu) VALUES ("$urunId", "$pisirmeSekli", "$aciDurumu")', 
        
      );
      logger.i('Yeni sipariş detayı eklendi: $urunId, $pisirmeSekli, $aciDurumu');
    } catch (e) {
      logger.e('Sipariş detayı eklenirken hata oluştu: $e');
    }
  }

  // Alternatif ürünleri getiren fonksiyon
  Future<List<Map<String, dynamic>>> getAlternatifUrunler(int urunId) async {
  try {
    var result = await _db.query(
      'SELECT urun_adi, fiyat, image_path FROM urunler WHERE kategori_id != $urunId ORDER BY RAND() LIMIT 5',
    );
    return result.rows.map((row) => Map<String, dynamic>.from(row)).toList();
  } catch (e) {
    logger.e('Alternatif ürünler çekilirken hata oluştu: $e');
    return [];
  }
}



  // Veritabanı bağlantısını kapatma fonksiyonu
  Future<void> close() async {
    await _db.close();
  }
}

