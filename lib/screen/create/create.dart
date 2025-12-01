import 'package:flutter/material.dart';
import 'package:flutter_rpg1/home/home.dart';
import 'package:flutter_rpg1/home/theme.dart';
import 'package:flutter_rpg1/models/character.dart';
import 'package:flutter_rpg1/services/character_store.dart';
import 'package:flutter_rpg1/shared/styled_button.dart';
import 'package:flutter_rpg1/shared/styled_text.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_rpg1/models/vocation.dart';
import 'package:flutter_rpg1/screen/create/vacation_card.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

var uuid = const Uuid();

class CreateScreen extends StatefulWidget {
  const CreateScreen({super.key});

  @override
  State<CreateScreen> createState() => _CreateState();
}

class _CreateState extends State<CreateScreen> {
  final _namecontoller = TextEditingController();
  final _slogancontoller = TextEditingController();

  @override
  void dispose() {
    _namecontoller.dispose();
    _slogancontoller.dispose();
    super.dispose();
  }

  // handling vocation selection
  Vocation selectedVocation = Vocation.junkie;
  void updateVocation(Vocation vocation) {
    setState(() {
      selectedVocation = vocation;
    });
  }

  //sumbit handler
  void handleSubmit() {
    if (_namecontoller.text.trim().isEmpty) {
      // show erroe dialog
      showDialog(
        context: context,
        builder: (ctx) {
          return AlertDialog(
            title: const StyledHeading('Missing character Name'),
            content: const StyledText(
              'Every good RPG character needs a great name',
            ),
            actions: [
              StyledButton(
                onPressed: () {
                  Navigator.pop(ctx);
                },
                child: StyledHeading('close'),
              ),
            ],
            actionsAlignment: MainAxisAlignment.center,
          );
        },
      );
      return;
    }
    if (_slogancontoller.text.trim().isEmpty) {
      // show erroe dialog
      showDialog(
        context: context,
        builder: (ctx) {
          return AlertDialog(
            title: const StyledHeading('Missing Slogen'),
            content: const StyledText('Remember to add a catchy slogan...'),
            actions: [
              StyledButton(
                onPressed: () {
                  Navigator.pop(ctx);
                },
                child: StyledHeading('close'),
              ),
            ],
            actionsAlignment: MainAxisAlignment.center,
          );
        },
      );

      return;
    }
       

    Provider.of<CharacterStore>(context, listen: false)
    .addCharacter(Character(
      name: _namecontoller.text.trim(),
        slogan: _slogancontoller.text.trim(),
        vocation: selectedVocation,
        id: uuid.v4(),

    ));


    Navigator.push(context, MaterialPageRoute(builder: (ctx) => const Home()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const StyledTitle('characterc Creation'),
        centerTitle: true,
      ),
      body: Container(
        padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
        child: SingleChildScrollView(
          //تشغل المساحة المتبقيه
          child: Column(
            children: <Widget>[
              //welcome message
              Center(child: Icon(Icons.code, color: AppColors.primaryColor)),
              const Center(child: StyledHeading('welcome, new player.')),
              const Center(
                child: StyledHeading(
                  'create a name & slogan for your character.',
                ),
              ),
              const SizedBox(height: 30),

              //input for name and slogan
              TextField(
                controller: _namecontoller,
                style: GoogleFonts.kanit(
                  textStyle: Theme.of(context).textTheme.bodyMedium,
                ),
                cursorColor: AppColors.textColor,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.person_2),
                  label: StyledText('Character name'),
                ),
              ),
              const SizedBox(height: 0),
              TextField(
                controller: _slogancontoller,
                style: GoogleFonts.kanit(
                  textStyle: Theme.of(context).textTheme.bodyMedium,
                ),
                cursorColor: AppColors.textColor,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.chat),
                  label: StyledText('Character slogan  '),
                ),
              ),
              const SizedBox(height: 30),

              //select vocation title
              Center(child: Icon(Icons.code, color: AppColors.primaryColor)),
              const Center(child: StyledHeading('choose a vocation.')),
              const Center(
                child: StyledHeading('this determines your avilable skills.'),
              ),
              const SizedBox(height: 30),

              //vocation card
              VacationCard(
                selected: selectedVocation == Vocation.junkie,
                onTap: updateVocation,
                vocation: Vocation.junkie,
              ),
              VacationCard(
                selected: selectedVocation == Vocation.ninja,
                onTap: updateVocation,
                vocation: Vocation.ninja,
              ),
              VacationCard(
                selected: selectedVocation == Vocation.raider,
                onTap: updateVocation,
                vocation: Vocation.raider,
              ),
              VacationCard(
                selected: selectedVocation == Vocation.wizard,
                onTap: updateVocation,
                vocation: Vocation.wizard,
              ),

              // good luck message
              Center(child: Icon(Icons.code, color: AppColors.primaryColor)),
              const Center(child: StyledHeading('good luck')),
              const Center(child: StyledHeading('and enjoy the journey.')),
              const SizedBox(height: 30),

              Center(
                child: StyledButton(
                  onPressed: handleSubmit,
                  child: const StyledHeading('Create Character'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
