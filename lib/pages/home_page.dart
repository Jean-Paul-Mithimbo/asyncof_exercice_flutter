import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'event_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Image.asset("assets/images/a.png"),
          SvgPicture.asset(
            "assets/images/conversation-svgrepo-com.svg",
            height: 250,
            width: 250,
          ),
          const Text(
            "InnovaShop",
            style: TextStyle(fontSize: 42, fontFamily: 'Poppins'),
          ),
          const Text(
            "Bienvenue chez InnovaShop ,plateforme de vente.",
            style: TextStyle(
              fontSize: 20,
            ),
            textAlign: TextAlign.center,
          ),
          const Padding(padding: EdgeInsets.only(top: 10)),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                PageRouteBuilder(pageBuilder: (_, __, ___) => const EventPage()),
              );
            },
            style: const ButtonStyle(
              padding: WidgetStatePropertyAll(EdgeInsets.all(15)),
              backgroundColor: WidgetStatePropertyAll(Colors.redAccent),
            ),
            label: const Text(
              "Afficher le planing",
              style: TextStyle(
                fontSize: 20,
              ),
            ),
            icon: const Icon(Icons.calendar_month),
          ),
        ],
      ),
    );
  }
}
