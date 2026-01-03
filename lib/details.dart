import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
    
      home: Details(),
    );
  }
}


class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  // Incrémente le compteur
  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Nombre de clics :'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        child: const Icon(Icons.add),
      ),
    );
  }
}

// Page Details du produit
class Details extends StatefulWidget {
  @override
  State<Details> createState() => _DetailsState();
}

class _DetailsState extends State<Details> {
  String selectedSize = '6Y';
  int selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    // Rendre la barre de statut transparente
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
    );

    return Scaffold(
      backgroundColor: const Color(0xFFE8E8E8),

      body: Center(
        child: Container(
          // Dimensions simulant un écran mobile
          width: 390,
          height: 844,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(40),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 30,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(40),
            child: Stack(
              children: [
                // Partie haute 
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  bottom: 420,
                  child: Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Color(0xFF6B5D41),
                          Color(0xFF6B5D41),
                          Color(0xFFF4E8D0),
                          Color(0xFFF4E8D0),
                        ],
                        stops: [0.0, 0.5, 0.5, 1.0],
                      ),
                    ),
                    child: Stack(
                      children: [
                        // Barre de statut personnalisée
                        Positioned(
                          top: 10,
                          left: 20,
                          right: 20,
                          child: SizedBox(
                            height: 44,
                            child: Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                              children: const [
                                Text(
                                  '9:41',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                                Row(
                                  children: [
                                    Icon(Icons.signal_cellular_4_bar,
                                        size: 16, color: Colors.white),
                                    SizedBox(width: 5),
                                    Icon(Icons.wifi,
                                        size: 16, color: Colors.white),
                                    SizedBox(width: 5),
                                    Icon(Icons.battery_full,
                                        size: 20, color: Colors.white),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),

                        // Boutons retour et favori
                        Positioned(
                          top: 70,
                          left: 20,
                          right: 20,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              GestureDetector(
                                onTap: () => Navigator.pop(context),
                                child: Container(
                                  width: 45,
                                  height: 45,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.white,
                                  ),
                                  child: const Icon(Icons.arrow_back),
                                ),
                              ),
                              Container(
                                width: 45,
                                height: 45,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.white,
                                ),
                                child:
                                    const Icon(Icons.favorite_border),
                              ),
                            ],
                          ),
                        ),

                        // Texte décoratif NIKE
                        Center(
                          child: Text(
                            'NIKE',
                            style: TextStyle(
                              fontSize: 140,
                              fontWeight: FontWeight.w900,
                              color: Colors.white.withOpacity(0.15),
                              letterSpacing: -8,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Carte blanche du bas
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    height: 440,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(30),
                      ),
                    ),
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(25),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Infos produit, tailles, onglets, boutons
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Onglet sélectionnable
  Widget _buildTab(String text, int index) {
    return GestureDetector(
      onTap: () => setState(() => selectedTab = index),
      child: Column(
        children: [
          Text(
            text,
            style: TextStyle(
              fontWeight:
                  selectedTab == index ? FontWeight.w600 : FontWeight.normal,
              color:
                  selectedTab == index ? Colors.black : Colors.grey,
            ),
          ),
          if (selectedTab == index)
            Container(width: 40, height: 2, color: Colors.black),
        ],
      ),
    );
  }

  // Bouton de sélection de taille
  Widget tailleBouton(String taille) {
    return GestureDetector(
      onTap: () => setState(() => selectedSize = taille),
      child: Container(
        padding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color:
              selectedSize == taille ? Colors.black : Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          taille,
          style: TextStyle(
            color:
                selectedSize == taille ? Colors.white : Colors.black,
          ),
        ),
      ),
    );
  }
}