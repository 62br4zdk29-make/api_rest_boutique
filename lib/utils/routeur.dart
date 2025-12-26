import 'package:api_rest_boutique/pages/page_acceuil.dart';
import 'package:api_rest_boutique/pages/page_details_profil.dart';
import 'package:flutter/material.dart';
import '../pages/page_compteur.dart';

abstract class Routeur {
  static const String routeInitiale = '/page-compteur';
  static final Map<String, WidgetBuilder> routes = {
    routeInitiale: (context) => const PageCompteur(),
    "/page-acceuil": (context) => const PageAcceuil(),
    "/page-details-profil": (context) => const PageDetailsProfil(),
  };
}
