import 'package:asycof/pages/add_event_page.dart';
import 'package:asycof/pages/event_page.dart';
import 'package:asycof/pages/home_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';


void  main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // changement index page  bottom navigationbar
  int _currentIndex=0;
  void setCurrentIndex(int index){
    setState(() {
      _currentIndex=index;
    });
  }


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: [
            const Text('Acuiel'),
            const Text('Planing'),
            const Text('Ajout')
          ][_currentIndex],
        ),
        body: [
          HomePage(),
          EventPage(),
          AddEventPage()
        ][_currentIndex],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _currentIndex,
          type: BottomNavigationBarType.fixed,
          onTap: (index)=>setCurrentIndex(index),
          selectedItemColor: Colors.redAccent,
          unselectedItemColor: Colors.grey,
          elevation: 10,
          iconSize: 32,

          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Acueil',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.calendar_month),
              label: 'Planing',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.add),
              label: 'Ajout',
            )
          ],
        ),
      ),
    );
  }
}

