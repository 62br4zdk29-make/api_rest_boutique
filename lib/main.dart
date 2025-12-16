import 'package:api_rest_boutique/pages/page_acceuil.dart';
import 'package:api_rest_boutique/utils/app_constants.dart';
import 'package:flutter/material.dart';
import 'utils/theme_perso.dart';
import 'utils/routeur.dart';
void main() {
  runApp(MonAppli());
}
class MonAppli extends StatelessWidget {
  const MonAppli({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.nomDeApplication,
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system,
      theme: ThemePerso.modeclair,
      darkTheme: ThemePerso.modesombre,
      initialRoute: Routeur.routeInitiale,
      onUnknownRoute: (settings) => MaterialPageRoute(builder: (context) => PageAcceuil()),
      routes: Routeur.routes,
    );
  }
}         