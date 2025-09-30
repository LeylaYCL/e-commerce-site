import 'package:flutter/material.dart';
import 'package:uygulama/main.dart';
import 'package:uygulama/urun_ekleme.dart';

class OrderType extends StatelessWidget {
  const OrderType({super.key});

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
      body: Stack(
        children: [
          Column(
            children: [
              const SizedBox(height: 20),
              Image.asset(
                'lib/assets/images/image3-Photoroom.png',
                height: 100,
              ),
              const SizedBox(height: 30),
              const Text(
                "Burada mı yiyeceksiniz",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              const Text(
                "yoksa paket mi olsun?",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 70),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const UrunEkleme()),
                      );
                    },
                    child: Column(
                      children: [
                        Image.asset(
                          'lib/assets/images/burada.jpg',
                          height: 80,
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          "Burada",
                          style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const UrunEkleme()),
                      );
                    },
                    child: Column(
                      children: [
                        Image.asset(
                          'lib/assets/images/paket.jpg',
                          height: 80,
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          "Paket",
                          style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
      
    );
  }
}
