import 'package:flutter/material.dart';

class PageDetailsProfil extends StatefulWidget {
  const PageDetailsProfil({super.key});

  @override
  State<PageDetailsProfil> createState() => _PageDetailsProfilState();
}

class _PageDetailsProfilState extends State<PageDetailsProfil> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        foregroundColor: Theme.of(context).appBarTheme.foregroundColor,
        title: Text("Page Details profil"),
      ),
      body: Center(
        child: Container(
          width: MediaQuery.of(context).size.width,
          margin: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
          decoration: BoxDecoration(
            border: Border.all(
              color: Theme.of(context).colorScheme.primary,
              width: 3
            )
          ),
        ),
      ),
    );
  }
}