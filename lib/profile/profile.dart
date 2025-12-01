import 'package:flutter/material.dart';
import 'package:flutter_rpg1/home/theme.dart';
import 'package:flutter_rpg1/models/character.dart';
import 'package:flutter_rpg1/profile/skill_list.dart';
import 'package:flutter_rpg1/profile/stats_table.dart';
import 'package:flutter_rpg1/services/character_store.dart';
import 'package:flutter_rpg1/shared/styled_button.dart';
import 'package:flutter_rpg1/shared/styled_text.dart';
import 'package:provider/provider.dart';

class Profile extends StatelessWidget {
  const Profile({super.key, required this.character});

  final Character character;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: StyledTitle(character.name)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // basic info - image, vocation, desecription
            Container(
              padding: const EdgeInsets.all(15),
              child: Row(
                children: [
                  Image.asset(
                    'assets/img/vocations/${character.vocation.image}',
                    width: 140,
                    height: 140,
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        StyledHeading(character.vocation.title),
                        StyledText(character.vocation.description),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // weapon and ability and slogan
            const SizedBox(height: 20),
            Center(child: Icon(Icons.code, color: AppColors.primaryColor)),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                color: AppColors.secondaryColor,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const StyledHeading('slogan'),
                    StyledText(character.slogan),
                    const SizedBox(height: 10),

                    const StyledHeading('weapon of Choice'),
                    StyledText(character.vocation.weapon),
                    const SizedBox(height: 10),

                    const StyledHeading('unique Ability'),
                    StyledText(character.vocation.ability),
                    const SizedBox(height: 10),
                  ],
                ),
              ),
            ),

            // stats & skills
            Container(
              alignment: Alignment.center,
              child: Column(
                children: [StatsTable(character), SkillList(character)],
              ),
            ),

            //save button
            StyledButton(
              onPressed: () {
                Provider.of<CharacterStore>(
                  context,
                  listen: false,
                ).saveCharacter(character);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const StyledHeading('Character was saved.'),
                    showCloseIcon: true,
                    duration: const Duration(seconds: 2),
                    backgroundColor: AppColors.secondaryColor,
                  ),
                );
              },
              child: const StyledHeading('save character'),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
