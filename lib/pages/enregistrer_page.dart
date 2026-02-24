import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:initiation_flutter/widgets/safari_button.dart';
import 'package:initiation_flutter/widgets/safari_textfield.dart';

class EnregistrerPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        constraints: BoxConstraints.expand(),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color.fromARGB(255, 227, 68, 116), Color(0xFF44388C)],
          ),
        ),
        padding: EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 50),
              Text(
                "SAFARI",
                textAlign: TextAlign.center,
                style: GoogleFonts.monoton(color: Colors.white, fontSize: 24),
              ),
              SizedBox(height: 30),
              SafariTextField(hintText: "email", icon: Icons.email),
              SizedBox(height: 30),
              SafariTextField(
                hintText: "mot de passe",
                icon: Icons.password,
                obscureText: true,
              ),
              SizedBox(height: 30),
              SafariTextField(
                hintText: "confirmer mot de passe",
                icon: Icons.password,
                obscureText: true,
              ),
              SizedBox(height: 30),
              SafariButton(libelle: "s'enregistrer", onPressed: () {}),
              SizedBox(height: 30),
              Text(
                "déjà enregistré ?",
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(color: Colors.white, fontSize: 16),
              ),
              SizedBox(height: 30),
              SafariButton(
                libelle: "se connecter",
                onPressed: () {
                  Navigator.of(context).pushNamed("/");
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
