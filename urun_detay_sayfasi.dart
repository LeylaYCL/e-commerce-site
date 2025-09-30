import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'database_service.dart';

class UrunDetaySayfasi extends StatefulWidget {
  final int urunId; // Ürün ID'si
  

  const UrunDetaySayfasi({super.key, required this.urunId});

  @override
  UrunDetaySayfasiState createState() => UrunDetaySayfasiState();
}

class UrunDetaySayfasiState extends State<UrunDetaySayfasi> {
  final DatabaseService _dbService = DatabaseService();
  Map<String, dynamic>? urun;
  List<Map<String, dynamic>> siparisDetaylari = [];
  List<Map<String, dynamic>> alternatifUrunler = []; // Alternatif ürünler listesi
  String kategoriAd = ''; // Kategori adı için bir değişken
  bool isLoading = true;
  var logger = Logger();

  String selectedPisirmeSekli = ''; // Seçilen pişirme şekli
  String selectedAciDurumu = ''; // Seçilen acı durumu

  @override
  void initState() {
    super.initState();
    _initializeDatabaseAndFetchDetails(); // Veritabanını başlat ve verileri getir
  }

  void _initializeDatabaseAndFetchDetails() async {
    try {
      await _dbService.initialize();
      _fetchUrunDetay();
      _fetchSiparisDetaylari(); // Sipariş detaylarını getir
      _fetchAlternatifUrunler(); // Alternatif ürünleri getir
    } catch (e) {
      logger.e('Veritabanı başlatılırken hata oluştu: $e');
      setState(() {
        isLoading = false;
      });
    }
  }

  void _fetchUrunDetay() async {
    try {
      var fetchedUrun = await _dbService.getUrunById(widget.urunId);
      setState(() {
        urun = fetchedUrun;
        kategoriAd = fetchedUrun['kategori_ad'] ?? ''; // Kategori adını alıyoruz
        isLoading = false;
      });
      logger.i('Çekilen ürün detayları: $urun');
    } catch (e) {
      logger.e('Hata: $e');
      setState(() {
        isLoading = false;
      });
    }
  }

  void _fetchSiparisDetaylari() async {
  try {
    int siparisId = 1; // Örnek siparis_id, gerçek senaryoda bu dinamik olmalı
    var fetchedSiparisDetaylari = await _dbService.getSiparisDetaylari(siparisId);
    setState(() {
      siparisDetaylari = fetchedSiparisDetaylari;
      isLoading = false;
    });
    logger.i('Çekilen sipariş detayları: $siparisDetaylari');
  } catch (e) {
    logger.e('Sipariş detayları çekilirken hata oluştu: $e');
    setState(() {
      isLoading = false;
    });
  }
}
  

  void _fetchAlternatifUrunler() async {
    try {
      var fetchedAlternatifUrunler = await _dbService.getAlternatifUrunler(widget.urunId);
      setState(() {
        alternatifUrunler = fetchedAlternatifUrunler;
      });
      logger.i('Çekilen alternatif ürünler: $alternatifUrunler');
    } catch (e) {
      logger.e('Alternatif ürünler çekilirken hata oluştu: $e');
    }
  }

  void _onPisirmeSekliSelected(String value) {
    setState(() {
      selectedPisirmeSekli = value;
    });
  }

  void _onAciDurumuSelected(String value) {
    setState(() {
      selectedAciDurumu = value;
    });
  }

  @override
  void dispose() {
    _dbService.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Scaffold(
        appBar: AppBar(title: const Text('')),
        body: const Center(child: CircularProgressIndicator()),
      );
    } else {
      return Scaffold(
        appBar: AppBar(
          title: Text(kategoriAd.isNotEmpty ? kategoriAd : 'Ürün Detayı'), // Kategori adını başlıkta gösteriyoruz
        ),
        body: urun == null
            ? const Center(child: Text('Ürün bulunamadı'))
            : Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      urun?['urun_adi'] ?? '',
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      urun?['aciklama'] ?? 'Bu ürün hakkında açıklama bulunmamaktadır.',
                      style: const TextStyle(fontSize: 16),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10.0),
                          child:  Card(
                                child: Column(
                                  children: [
                                    Image.asset(
                                      'lib/assets/images/${urun?['image_path']}',  // Alternatif ürün resmi
                                      height: 130,
                                      width: 130,
                                      fit: BoxFit.cover,
                                    ),
                                  ],
                                ),
                              ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (kategoriAd == 'Kebaplar') ...[
                                const Text(
                                  'PİŞME ŞEKLİ',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                  textAlign: TextAlign.center,
                                ),
                                Wrap(
                                  spacing: 4.0,
                                  runSpacing: 2.0,
                                children: ['Az', 'Orta', 'Çok'].map((value) {
                                  return ChoiceChip(
                                label: Text(value),
                                labelStyle: const TextStyle(fontSize: 12),
                                padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                                selected: selectedPisirmeSekli == value,
                                selectedColor: const Color.fromARGB(255, 95, 230, 83),  // Seçildiğinde arka plan rengi
                                
                                onSelected: (isSelected) {
                              _onPisirmeSekliSelected(isSelected ? value : '');
                                },
                              );
                            }).toList(),
                          ),
                                const SizedBox(height: 16),
                                const Text(
                                  'ACI DURUMU',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                  textAlign: TextAlign.center,
                                ),
                                Wrap(
                                  spacing: 4.0,
                                  runSpacing: 2.0,
                                  children: ['Az', 'Orta', 'Çok'].map((value) {
                                    return ChoiceChip(
                                      label: Text(value),
                                      labelStyle: const TextStyle(fontSize: 12),
                                      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                                      selected: selectedAciDurumu == value,
                                      selectedColor: const Color.fromARGB(255, 95, 230, 83),
                                      onSelected: (isSelected) {
                                        _onAciDurumuSelected(isSelected ? value : '');
                                      },
                                    );
                                  }).toList(),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        '${urun?['fiyat']} TL',
                        style: const TextStyle(
                          fontSize: 20,
                          color: Color.fromARGB(255, 239, 48, 48),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),


                  //alternatif ürün kısmı


                    const SizedBox(height: 16),
                    if (alternatifUrunler.isNotEmpty) ...[
                      
                      const SizedBox(height: 10),
                      SizedBox(
                        height: 120,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: alternatifUrunler.length,
                          itemBuilder: (context, index) {
                            final urun = alternatifUrunler[index];
                            return GestureDetector(
                              onTap: () {
                                // Alternatif ürüne tıklandığında yapılacak işlemler
                                
                              },
                              child: Card(
                                child: Column(
                                  children: [
                                    Image.asset(
                                      'lib/assets/images/${urun['image_path']}',  // Alternatif ürün resmi
                                      height: 70,
                                      width: 70,
                                      fit: BoxFit.cover,
                                    ),
                                    Text(urun['urun_adi']),
                                    Text('${urun['fiyat']} TL'),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],






                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            // Sipariş iptal işlemleri burada yapılacak
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color.fromARGB(255, 252, 86, 74),
                          ),
                          child: const Text('Sipariş İptal'),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            // Sepete ekleme işlemleri burada yapılacak
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color.fromARGB(255, 58, 192, 46),
                          ),


                          child: const Text('Sepete Ekle'),
                          
                        ),
                      ],
                    ),
                  ],
                ),
              ),
      );
    }
  }
}
