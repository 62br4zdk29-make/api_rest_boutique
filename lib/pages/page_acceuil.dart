import 'dart:convert';

import 'package:api_rest_boutique/utils/components/end_drawer_perso.dart';
import 'package:api_rest_boutique/utils/services/api_services.dart';
import 'package:flutter/material.dart';

class PageAcceuil extends StatefulWidget {
  const PageAcceuil({super.key});

  @override
  State<PageAcceuil> createState() => PageAcceuilState();
}

class PageAcceuilState extends State<PageAcceuil> {
  List<Map<String, dynamic>> data = [];
  bool _isloading = false;

  @override
  void initState() {
    super.initState();
    ApiServices apiServices = ApiServices();
    setState(() {
      _isloading = true;
    });

    apiServices.getData("https://jsonplaceholder.typicode.com/users").then((
      result,
    ) {
      print(jsonEncode(result));
      setState(() {
        _isloading = false;
        data = List<Map<String, dynamic>>.from(result);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: EndDrawerPerso(),
      appBar: AppBar(
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        foregroundColor: Theme.of(context).appBarTheme.foregroundColor,
        title: Text("Page Accueil"),
      ),
      body: Center(
        child: SafeArea(
          bottom: true,
          child: Container(
            margin: EdgeInsets.all(10),
            width: MediaQuery.of(context).size.width,
            decoration: BoxDecoration(
              border: Border.all(
                color: Theme.of(context).colorScheme.primary,
                width: 3,
              ),
              borderRadius: BorderRadius.all(Radius.circular(10)),
            ),
            child: _isloading
                ? Center(child: CircularProgressIndicator())
                : ((data.length > 0)
                      ? ListView.separated(
                          itemBuilder: (context, index) {
                            return 
                            ListTile(
                              onTap: () {
                              Navigator.pushNamed(context, "/page-details-profil");
                             },
                              leading: CircleAvatar(
                                backgroundImage: NetworkImage(
                                  "https://i.pravatar.cc/150?img=${data[index]['id']}",
                                ),
                                radius: 60,
                              ),
                              title: Text(data[index]['name']),
                              subtitle: Text(data[index]['email']),
                            );
                          },
                          separatorBuilder: (context, index) {
                            return Divider(
                              color: Theme.of(context).colorScheme.tertiary,
                              thickness: 4,
                            );
                          },
                          itemCount: data.length,
                        )
                      : Center(
                          child: Text(
                            "liste vide",
                            style: Theme.of(context).textTheme.headlineMedium,
                          ),
                        )),
          ),
        ),
      ),
    );
  }
}
