import 'package:flutter/material.dart';
import 'package:uygulama/order_type.dart';



void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: Scaffold(
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(kToolbarHeight + 35.0),
          child: AppBar(
            flexibleSpace: SafeArea(
              child: Container(
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('lib/assets/images/logo.jpg'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),
        ),
        body: Builder(                      // Doğru context'i sağlamak için Builder kullanıyoruz
          builder: (BuildContext context) {
            return Stack(
              fit: StackFit.expand,
              children: [
                Positioned(
                  child: Container(
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage("lib/assets/images/mainimg.jpg"),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 10,
                  left: 90,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const OrderType()),
                      );
                    },
                    child: Image.asset(
                      "lib/assets/images/image3-Photoroom.png",
                      height: 600,
                      width: 200,
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
