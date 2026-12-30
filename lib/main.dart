// Activité 4.2 
// TCHANDAO Eric

import 'package:flutter/material.dart';

void main() {
  runApp(const MonAppli());
}

// MonAppli : configuration générale de l'application

class MonAppli extends StatelessWidget {
  const MonAppli({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Magazine',
      debugShowCheckedModeBanner: false,
      home: const pageAccueil(),
    );
  }
}

// pageAccueil : écran principal

class pageAccueil extends StatelessWidget {
  const pageAccueil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pink,
        centerTitle: true,
        title: const Text(
          'Magazine Infos',
          style: TextStyle(color: Colors.white),
        ),
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.white),
          onPressed: () {},
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: const [
            Image(image: AssetImage('assets/images/magazineInfo.png')),
            PartieTitre(),
            PartieTexte(),
            PartieIcone(),
            PartieRubrique(),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.pink,
        onPressed: () {
          print('Tu as cliqué dessus');
        },
        child: const Text(
          'Click',
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}

// PartieTitre : titre + sous-titre

class PartieTitre extends StatelessWidget {
  const PartieTitre({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            'Bienvenue au Magazine Infos',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 4),
          Text(
            'Votre magazine numérique, votre source d’inspiration',
            style: TextStyle(
              fontSize: 13,
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ),
    );
  }
}


// PartieTexte : paragraphe descriptif

class PartieTexte extends StatelessWidget {
  const PartieTexte({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: const Text(
        'Magazine Infos est bien plus qu’un simple magazine d’informations. '
        'C’est votre passerelle vers le monde, une source inestimable de '
        'connaissances et d’actualités soigneusement sélectionnées pour vous '
        'éclairer sur les enjeux mondiaux, la culture, la science, et même '
        'le divertissement.',
        style: TextStyle(fontSize: 13, height: 1.5),
      ),
    );
  }
}

// PartieIcone : TEL / MAIL / PARTAGE

class PartieIcone extends StatelessWidget {
  const PartieIcone({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: const [
          _IconeAvecTexte(icone: Icons.call, texte: 'TEL'),
          _IconeAvecTexte(icone: Icons.mail, texte: 'MAIL'),
          _IconeAvecTexte(icone: Icons.share, texte: 'PARTAGE'),
        ],
      ),
    );
  }
}

// Petit widget privé pour réutiliser le motif icône + texte
class _IconeAvecTexte extends StatelessWidget {
  final IconData icone;
  final String texte;
  const _IconeAvecTexte({required this.icone, required this.texte});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icone, color: Colors.pink, size: 28),
        const SizedBox(height: 4),
        Text(
          texte,
          style: const TextStyle(color: Colors.pink, fontSize: 12),
        ),
      ],
    );
  }
}

// PartieRubrique : deux images côte à côte

class PartieRubrique extends StatelessWidget {
  const PartieRubrique({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset('assets/images/rubrique1.png'),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset('assets/images/rubrique2.png'),
            ),
          ),
        ],
      ),
    );
  }
}