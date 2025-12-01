import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_rpg1/models/stats.dart';
import 'package:flutter_rpg1/models/vocation.dart';
import 'package:flutter_rpg1/models/skill.dart';

class Character with Stats {
  //constructor
  Character({
    required this.name,
    required this.slogan,
    required this.id,
    required this.vocation,
  });

  //fields
  final Set<Skill> skills = {};
  final Vocation vocation;
  final String name;
  final String slogan;
  final String id;
  bool _isFav = false;

  //fields
  bool get isFav => _isFav;

  void toggleIsFav() {
    _isFav = !_isFav;
  }

  void updateSkill(Skill skill) {
    skills.clear();
    skills.add(skill);
  }

  // character to firestore
  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'slogan': slogan,
      'isFav': _isFav,
      'vocation': vocation.toString(),
      'skills': skills.map((s) => s.id).toList(),
      'stats': statsAsMap,
      'points': point,
    };
  }

  //character from firestore (map)
  factory Character.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> snapshot,
    SnapshotOptions? option,
  ) {
    //get data from snapshot
    final data = snapshot.data()!;

    //make character instance
    final character = Character(
      name: data['name'],
      slogan: data['slogan'],
      id: snapshot.id,
      vocation: Vocation.values.firstWhere(
  (v) => v.toString().split('.').last.toLowerCase() == 
         (data['vocation'] ?? '').toString().toLowerCase(),
  orElse: () => Vocation.wizard, // فfallback افتراضي لو ما تطابقت أي قيمة
),

    );
    //update skills
    for (String id in data['skills']) {
      Skill skill = allSkills.firstWhere((element) => element.id == id);
      character.updateSkill(skill);
    }
    //set isFav
    if (data['isFav'] == true) {
      character.toggleIsFav();
    }
    //assign stats & points
    character.setStats(point: data['points'], stats: data['stats']);
    return character;
  }
}

//dummy character date
List<Character> characters = [
  Character(
    id: '1',
    name: 'Klara',
    vocation: Vocation.wizard,
    slogan: 'Kapumf!',
  ),
  Character(
    id: '2',
    name: 'Jonny',
    vocation: Vocation.junkie,
    slogan: 'Light me up!',
  ),
  Character(
    id: '3',
    name: 'Crimson',
    vocation: Vocation.raider,
    slogan: 'Fire in the hole!',
  ),
  Character(
    id: '4',
    name: 'Shaun',
    vocation: Vocation.ninja,
    slogan: 'Alright then gang!',
  ),
];
