import 'package:flutter/material.dart';
import 'package:toku/Components/list_Item.dart';
import 'package:toku/Components/pharess_item.dart';
import 'package:toku/models/Item.dart';

class PharessPage extends StatelessWidget {
  const PharessPage({Key? key}) : super(key: key);
  final List<ItemModel> item = const [
    ItemModel(
        jbName: 'Kōdoku suru koto o wasurenaide kudasai',
        enName: 'dont forget to subscribe',
        sound: 'sounds/phrases/dont_forget_to_subscribe.wav'),
    ItemModel(
        jbName: 'Watashi wa puroguramingu ga daisukidesu',
        enName: 'I love programming',
        sound: 'sounds/phrases/i_love_programming.wav'),
    ItemModel(
        jbName: 'Puroguramingu wa kantandesu',
        enName: 'programming is easy',
        sound: 'sounds/phrases/programming_is_easy.wav'),
    ItemModel(
        jbName: 'Doko ni iku no',
        enName: 'where are you going',
        sound: 'sounds/phrases/where_are_you_going.wav'),
    ItemModel(
        jbName: 'Namae wa nan desu ka ?', // Fixed from Ojiya
        enName: 'what is your name ?',
        sound: 'sounds/phrases/what_is_your_name.wav'),
    ItemModel(
        jbName:
            'Watashi wa anime ga daisukidesu', // Capitalized to match formatting
        enName: 'i love anime',
        sound: 'sounds/phrases/i_love_anime.wav'),
    ItemModel(
      jbName: 'Go kibun wa ikagadesu ka ?',
      enName: 'how are you feeling ?',
      sound: 'sounds/phrases/how_are_you_feeling.wav',
    ),
    ItemModel(
      jbName: 'Kimasu ka ?',
      enName: 'are you coming ?',
      sound: 'sounds/phrases/are_you_coming.wav',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          'Phrases',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFF46322B),
      ),
      body: ListView.builder(
        itemCount: item.length,
        itemBuilder: (context, index) {
          return PharessItem(
            item: item[index],
            color: const Color(0xFF9C27B0),
          );
        },
      ),
    );
  }

  // List<Widget> getList(List<Number> numbers) {
  //   List<Widget> itemsList = [];
  //   for (int i = 0; i < numbers.length; i++) {
  //     itemsList.add(Item(
  //       number: numbers[i],
  //     ));
  //   }
  //   return itemsList;
  // }
}
