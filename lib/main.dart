import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Flutter Demo BottomNavBar",
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.purple),
        useMaterial3: true,
      ),
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentIndex = 0;
  //Pour la gestion des évènements lors du click sur un des boutons de navigation
  //nous avons déclarer une propriété du champ pour les pages
  List<Widget> pages = [
    Icon(Icons.home, size: 150),
    Icon(Icons.search_rounded, size: 150),
    Icon(Icons.account_box_rounded, size: 150),
    Icon(Icons.add, size: 150),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Demo BottomNavBar")),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (value) {
          setState(() {
            currentIndex = value;
          });
        },
        //le paramètre type à fixed pour faire apparaitre le nouvel élément de navigation.
        type: BottomNavigationBarType.fixed,
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Accueil"),
          BottomNavigationBarItem(
            icon: Icon(Icons.search_rounded),
            label: "Recherche",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_box_rounded),
            label: "Profil",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.add), label: "Ajouter"),
        ],
      ),
      body: Center(child: pages[currentIndex]),
    );
  }
}
