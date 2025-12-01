import 'package:flutter/material.dart';
import 'package:flutter_rpg1/home/character_card.dart';
import 'package:flutter_rpg1/screen/create/create.dart';
import 'package:flutter_rpg1/services/character_store.dart';
import 'package:flutter_rpg1/shared/styled_button.dart';
import 'package:flutter_rpg1/shared/styled_text.dart';
import 'package:provider/provider.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
void initState() {
  super.initState(); // ← يجب أن يكون قبل أي شيء
  Provider.of<CharacterStore>(context, listen: false).fetchCharacterOnce();
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const StyledTitle('your characters'),
        centerTitle: true,
      ),
      body: Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: Consumer<CharacterStore>(
                builder: (context, value, child) {
                  return ListView.builder(
                    itemCount: value.characters.length,
                    itemBuilder: (_, index) {
                      return CharacterCard(value.characters[index]);
                    },
                  );
                },
              ),
            ),

            StyledButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (ctx) => const CreateScreen()),
                );
              },
              child: const StyledHeading('Create now'),
            ),
          ],
        ),
      ),
    );
  }
}
