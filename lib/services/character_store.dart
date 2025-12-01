import 'package:flutter/material.dart';
import 'package:flutter_rpg1/models/character.dart';
import 'package:flutter_rpg1/services/firestore_service.dart';

class CharacterStore extends ChangeNotifier {
  final List<Character> _character = [];
  dynamic get characters => _character;

  // add character
  void addCharacter(Character character) {
    FirestoreService.addCharacter(character);
    _character.add(character);
    notifyListeners();
  }

  //save(update) characters
  Future<void> saveCharacter(Character character) async {
    await FirestoreService.updateCharacter(character);
    return;
  }

  //remove characters
  void removeCharacter(Character character) async {
    await FirestoreService.deleteCharacter(character);
    _character.remove(character);
    notifyListeners();
  }

  //initially fetch characters
  void fetchCharacterOnce() async {
    if (characters.length == 0) {
      final snapshot = await FirestoreService.getCharactersOnce();

      for (var doc in snapshot.docs) {
        _character.add(doc.data());
      }
      notifyListeners();
    }
  }
}
