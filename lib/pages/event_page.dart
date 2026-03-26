import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class EventPage extends StatefulWidget {
  const EventPage({super.key});

  @override
  State<EventPage> createState() => _EventPageState();
}

class _EventPageState extends State<EventPage> {
  final events=[

  ];
  @override
  Widget build(BuildContext context) {
    Future<void> showEventDetailDialog() async {
      return showDialog<void>(
        context: context,
        barrierDismissible: true, // user must tap button!
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text('AlertDialog Title'),
            content:  SingleChildScrollView(
              child: ListBody(
                children: <Widget>[
                  Image.asset('assets/images/a.png',height: 120,),
                  Text('This is a demo alert dialog.'),
                  Text('Would you like to approve of this message?'),
                ],
              ),
            ),
            actions: <Widget>[
              ElevatedButton.icon(
                  onPressed: (){},
                  label: Text('Ajouter calendrier'),
                icon: Icon(Icons.calendar_month),
              ),
              SizedBox(width: 50),
              TextButton(
                child: const Text('Approve'),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
            ],
          );
        },
      );
    }
    return Center(
      child: StreamBuilder(
          stream: FirebaseFirestore.instance.collection('events').orderBy('date',descending:true).snapshots(),
          builder: (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot){
            if (snapshot.connectionState == ConnectionState.waiting){
              return CircularProgressIndicator();
            }
            if(!snapshot.hasData){
              return Text("Aucune Conference");
            }
            List<dynamic> events =[];
            snapshot.data!.docs.forEach((element){
              events.add(element);
            });
            return ListView.builder(
              itemCount: events.length,
              itemBuilder: (context, index){
                final event=events[index];
                final avatar = event['avatar'].toString().toLowerCase();
                final speker = event['speaker'];
                final subject= event['subject'];
                final Timestamp timestamp= event['date'];
                final date = DateFormat.yMd().add_jm().format(timestamp.toDate());

                return Card(
                  child: ListTile(
                    leading: Image.asset(
                      "assets/images/$avatar.png",
                      height: 50,
                    ),
                    title: Text('$speker ($date)'),
                    subtitle: Text('$subject'),
                    trailing: IconButton(
                        icon: Icon(Icons.info),
                      onPressed: (){
                          showEventDetailDialog();
                      },
                    ),
                  ),
                );

              },
            );
          },
      ),
    );
  }
}
