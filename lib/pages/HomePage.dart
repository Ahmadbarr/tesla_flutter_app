import 'package:flutter/material.dart';
import 'SplashScreen.dart';
import 'main.dart';

// ================= APPLICATION ROOT =================
class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tesla',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(
          seedColor: kPrimaryColor,
        ),
      ),
      home: const SplashScreen(),
    );
  }
}

// ================= HOME PAGE =================
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        selectedItemColor: kPrimaryColor,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        currentIndex: 0,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Accueil",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.directions_car),
            label: "Trajets",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.inventory_2),
            label: "Colis",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle_outline),
            label: "Proposer",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profil",
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Bienvenue sur Tesla",
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 6),
              const Text(
                "Bonjour Mr/Mme 👋",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),

              // Recherche
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(
                    color: kPrimaryColor.withOpacity(0.25),
                  ),
                ),
                child: const TextField(
                  decoration: InputDecoration(
                    hintText: "Rechercher un trajet...",
                    border: InputBorder.none,
                    icon: Icon(Icons.search),
                    suffixIcon: CircleAvatar(
                      backgroundColor: kPrimaryColor,
                      child: Icon(Icons.location_on, color: Colors.white),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Boutons Trajet / Colis
              Row(
                children: [
                  Expanded(
                    child: ActionCard(
                      icon: Icons.directions_car,
                      title: "Trajet",
                      subtitle: "Trouver un covoiturage",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const TrajetPage(),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ActionCard(
                      icon: Icons.inventory_2,
                      title: "Colis",
                      subtitle: "Envoyer un colis",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ColisPage(),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Filtres
              Row(
                children: const [
                  FilterChipWidget(label: "Tous", selected: true),
                  SizedBox(width: 10),
                  FilterChipWidget(label: "Aujourd'hui"),
                  SizedBox(width: 10),
                  FilterChipWidget(label: "Instantané"),
                ],
              ),
              const SizedBox(height: 24),

              const Text(
                "Trajets disponibles",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Text(
                "Trouvez le trajet idéal près de chez vous",
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 16),

              // Liste des trajets
              const TripCard(
                initials: "SM",
                name: "Sophie M.",
                rating: "4.9",
                reviews: "156 avis",
                comfort: "Confort",
              ),
              const TripCard(
                initials: "AD",
                name: "Amadou Diallo",
                rating: "4.7",
                reviews: "98 avis",
                comfort: "Standard",
              ),
              const TripCard(
                initials: "FK",
                name: "Fatou Kaba",
                rating: "5.0",
                reviews: "212 avis",
                comfort: "Premium",
              ),
              const TripCard(
                initials: "MO",
                name: "Moussa Oumar",
                rating: "4.6",
                reviews: "73 avis",
                comfort: "Économique",
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ================= COMPOSANTS =================

class ActionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const ActionCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        splashColor: kPrimaryColor.withOpacity(0.15),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 8,
              )
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                backgroundColor: kLightViolet,
                child: Icon(icon, color: kPrimaryColor),
              ),
              const SizedBox(height: 12),
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: const TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class FilterChipWidget extends StatelessWidget {
  final String label;
  final bool selected;

  const FilterChipWidget({
    super.key,
    required this.label,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(label),
      backgroundColor: selected ? kPrimaryColor : Colors.white,
      labelStyle: TextStyle(
        color: selected ? Colors.white : kPrimaryColor,
      ),
      side: BorderSide(
        color: kPrimaryColor.withOpacity(0.3),
      ),
    );
  }
}

class TripCard extends StatelessWidget {
  final String initials;
  final String name;
  final String rating;
  final String reviews;
  final String comfort;

  const TripCard({
    super.key,
    required this.initials,
    required this.name,
    required this.rating,
    required this.reviews,
    required this.comfort,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
          )
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: kPrimaryColor,
            child: Text(
              initials,
              style: const TextStyle(color: Colors.white),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  "⭐ $rating • $reviews",
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
          Chip(
            label: Text(
              comfort,
              style: const TextStyle(color: kPrimaryColor),
            ),
            backgroundColor: kLightViolet,
          ),
        ],
      ),
    );
  }
}

// ================= PAGES =================

class TrajetPage extends StatelessWidget {
  const TrajetPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Trajets"),
        backgroundColor: kPrimaryColor,
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Text("Page Trajets"),
      ),
    );
  }
}

class ColisPage extends StatelessWidget {
  const ColisPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Colis"),
        backgroundColor: kPrimaryColor,
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Text("Page Colis"),
      ),
    );
  }
}