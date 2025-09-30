import 'package:uygulama/main.dart';
import 'package:flutter/material.dart';
import 'urun_detay_sayfasi.dart';
import 'database_service.dart';
import 'package:logger/logger.dart'; 

class UrunEkleme extends StatelessWidget {
  const UrunEkleme({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: MyHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  MyHomePageState createState() => MyHomePageState();
}

class MyHomePageState extends State<MyHomePage> {
  int _selectedIndex = 0;
  int? selectedKategoriId; // Başlangıçta bir kategori ID'si yok
  final DatabaseService _dbService = DatabaseService();
  final Logger logger = Logger(); // Logger instance oluşturuldu
  List<Map<String, dynamic>> kategoriler = [];

  @override
  void initState() {
    super.initState();
    _initializeDatabaseAndFetchKategoriler(); // Veritabanını başlat ve kategorileri getir
  }

  void _initializeDatabaseAndFetchKategoriler() async {
    try {
      await _dbService.initialize(); // Veritabanını başlatıyoruz
      _fetchKategoriler(); // Kategorileri çekiyoruz
    } catch (e) {
      logger.e('Veritabanı hatası: $e'); // print yerine logger kullanıldı
    }
  }

  Future<void> _fetchKategoriler() async {
    try {
      var fetchedKategoriler = await _dbService.getKategoriler();
      setState(() {
        kategoriler = fetchedKategoriler;
        if (kategoriler.isNotEmpty) {
          selectedKategoriId = kategoriler[0]['kategori_id']; // İlk kategoriyi varsayılan olarak seçiyoruz
        }
      });
    } catch (e) {
      logger.e('Kategoriler çekilirken hata oluştu: $e'); // print yerine logger kullanıldı
    }
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
      selectedKategoriId = kategoriler[index]['kategori_id'];
    });
  }

  final List<Widget> _pages = [
    GridView.count(
      crossAxisCount: 2,
      children: const [
        FoodItem(image: 'lib/assets/images/imagess1-Photoroom.png', name: 'Patlıcan Kebabı', urunId: 1),
        FoodItem(image: 'lib/assets/images/imagess2-Photoroom.png', name: 'Kuşbaşı', urunId: 2),
        FoodItem(image: 'lib/assets/images/imagess3-Photoroom.png', name: 'Adana Kebap', urunId: 3),
        FoodItem(image: 'lib/assets/images/imagess4-Photoroom.png', name: 'Tavuk Dürüm', urunId: 4),
        FoodItem(image: 'lib/assets/images/imagess5-Photoroom.png', name: 'Kola', urunId: 5),
        FoodItem(image: 'lib/assets/images/imagess6-Photoroom.png', name: 'Su', urunId: 6),
      ],
    ),
    
  
    
    // İkinci sayfanın içeriği

    GridView.count(
      crossAxisCount: 2,
      children: const [
        FoodItem(image: 'lib/assets/images/imagess1-Photoroom.png',name: 'Patlıcan Kebabı',urunId: 1),
        FoodItem(image: 'lib/assets/images/imagess2-Photoroom.png',name: 'Kuşbaşı',urunId: 2),
        FoodItem(image: 'lib/assets/images/imagess3-Photoroom.png',name: 'Adana Kebap',urunId: 3),
        FoodItem(image: 'lib/assets/images/imagess1-Photoroom.png',name: 'Patlıcan Kebabı',urunId: 1),
        FoodItem(image: 'lib/assets/images/imagess2-Photoroom.png', name: 'Kuşbaşı',urunId: 2),
        FoodItem(image: 'lib/assets/images/imagess3-Photoroom.png',name: 'Adana Kebap',urunId: 3),
      ],
    ),

    // Üçüncü sayfanın içeriği
    GridView.count(
      crossAxisCount: 2,
      children: const [
        FoodItem(image: 'lib/assets/images/imagess2-Photoroom.png',name: 'Kuşbaşı',urunId: 2),
        FoodItem(image: 'lib/assets/images/imagess3-Photoroom.png', name: 'Adana Kebap',urunId: 3),
        FoodItem(image: 'lib/assets/images/imagess2-Photoroom.png', name: 'Kuşbaşı',urunId: 2),
        FoodItem(image: 'lib/assets/images/imagess3-Photoroom.png',name: 'Adana Kebap',urunId: 3),
        FoodItem(image: 'lib/assets/images/imagess2-Photoroom.png', name: 'Kuşbaşı',urunId: 2),
        FoodItem(image: 'lib/assets/images/imagess3-Photoroom.png',name: 'Adana Kebap',urunId: 3),
      ],
    ),

    // Dördüncü sayfanın içeriği
    GridView.count(
      crossAxisCount: 2,
      children: const [
        FoodItem(image: 'lib/assets/images/imagess4-Photoroom.png', name: 'Tavuk Dürüm',urunId: 4),
        FoodItem(image: 'lib/assets/images/imagess4-Photoroom.png', name: 'Tavuk Dürüm',urunId: 4),
        FoodItem(image: 'lib/assets/images/imagess4-Photoroom.png', name: 'Tavuk Dürüm',urunId: 4),
        FoodItem(image: 'lib/assets/images/imagess4-Photoroom.png', name: 'Tavuk Dürüm',urunId: 4),
        FoodItem(image: 'lib/assets/images/imagess4-Photoroom.png', name: 'Tavuk Dürüm',urunId: 4),
      ],
     ),

     // Beşinci sayfanın içeriği
    GridView.count(
      crossAxisCount: 2,
      children: const [
        FoodItem(image: 'lib/assets/images/imagess5-Photoroom.png', name: 'Kola',urunId: 5),
        FoodItem(image: 'lib/assets/images/imagess6-Photoroom.png', name: 'Su',urunId: 6),
        FoodItem(image: 'lib/assets/images/imagess6-Photoroom.png', name: 'Su',urunId: 5),
        FoodItem(image: 'lib/assets/images/imagess5-Photoroom.png', name: 'Kola',urunId: 6),
      ],
    ),
    
    ];

    


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        flexibleSpace: Stack(
          children: [
            Container(
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('lib/assets/images/logoo-Photoroom.png'),
                ),
              ),
            ),
            Positioned(
              child: GestureDetector(
                onTap: () {},
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.home, color: Color.fromARGB(255, 236, 124, 64)),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const MyApp()),
                        );
                      },
                    ),
                    const Center(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: Container(
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 212, 211, 216),
                borderRadius: BorderRadius.circular(20.0),
              ),
              height: 100,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  SidebarItem(
                    imagePath: 'lib/assets/images/populer_icon.png',
                    text: "Popüler",
                    index: 0,
                    selectedIndex: _selectedIndex,
                    onTap: _onItemTapped,
                  ),
                  SidebarItem(
                    imagePath: 'lib/assets/images/kebaplar_icon.png',
                    text: "Kebaplar",
                    index: 1,
                    selectedIndex: _selectedIndex,
                    onTap: _onItemTapped,
                  ),
                  SidebarItem(
                    imagePath: 'lib/assets/images/izgara_icon.png',
                    text: "Izgaralar",
                    index: 2,
                    selectedIndex: _selectedIndex,
                    onTap: _onItemTapped,
                  ),
                  SidebarItem(
                    imagePath: 'lib/assets/images/durumler_icon.png',
                    text: "Dürümler",
                    index: 3,
                    selectedIndex: _selectedIndex,
                    onTap: _onItemTapped,
                  ),
                  SidebarItem(
                    imagePath: 'lib/assets/images/icecekler_icon.png',
                    text: "İçecekler",
                    index: 4,
                    selectedIndex: _selectedIndex,
                    onTap: _onItemTapped,
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(9.0),
              child: IndexedStack(
                index: _selectedIndex,
                children: _pages,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class SidebarItem extends StatelessWidget {
  final String imagePath;
  final String text;
  final int index;
  final int selectedIndex;
  final Function(int) onTap;

  const SidebarItem({
    super.key,
    required this.imagePath,
    required this.text,
    required this.index,
    required this.selectedIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onTap(index),
      child: Container(
        decoration: BoxDecoration(
          color: selectedIndex == index ? const Color.fromARGB(255, 150, 159, 166) : Colors.transparent,
          borderRadius: BorderRadius.circular(15.0),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(imagePath, height: 30),
              Text(text),
            ],
          ),
        ),
      ),
    );
  }
}

class FoodItem extends StatelessWidget {
  final String image;
  final String name;
  final int urunId; // Ürün ID'si

  const FoodItem({
    super.key,
    required this.image,
    required this.name,
    required this.urunId,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => UrunDetaySayfasi(urunId: urunId), // kategoriId yerine urunId gönderiyoruz
          ),
        );
      },
      child: Card(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(image, height: 80),
            const SizedBox(height: 10),
            Text(name),
          ],
        ),
      ),
    );
  }
}
  