import 'package:flutter/material.dart';
import 'package:learn_music/controller/search_controller.dart';
import 'package:learn_music/model/raw_model/bar_choice.dart';
import 'package:learn_music/views/music_view.dart';

class Home extends StatefulWidget {
  const Home({super.key});


  @override
  State<StatefulWidget> createState() {
    return HomeState();
  }

}

class HomeState extends State<Home> {
  int currentIndex = 0;
  List<BarChoice> items = [
    BarChoice(label: "Musique", iconData: Icons.music_note, page: MusicView()),
    BarChoice(label: "Favoris", iconData: Icons.whatshot, page: Container()),
    BarChoice(label: "Recherche", iconData: Icons.search, page: MySearchController()),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize( //Permet d'avoir une AppBar bcp plus modulable
          preferredSize: const Size.fromHeight(100), 
          child: SafeArea(child: Container(
            padding: const EdgeInsets.all(10),
            child: Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: const [
                    Spacer(), //Pour que les icons passe à droite
                    Icon(Icons.radio),
                    Icon(Icons.doorbell),
                    Icon(Icons.settings),
                  ],
                ),

                items[currentIndex].titleForAppBar // Afficher du Text
              ],
            ),
          ))
      ),
      
      body: items[currentIndex].page,

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
          items: items.map((i) => i.item).toList(),
          onTap: barTapped,
      ),
    );
  }

  barTapped(int index){
    setState(() {
      currentIndex = index;
    });
  }
}