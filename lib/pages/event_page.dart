import 'package:asycof/models/event_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';


class EventPage extends StatefulWidget {
  const EventPage({super.key});

  @override
  State<EventPage> createState() => _EventPageState();
}

class _EventPageState extends State<EventPage> {
  final events = [];
  @override
  Widget build(BuildContext context) {
    Future<void> showEventDetailDialog(Event eventData) async {
      return showDialog<void>(
        context: context,
        barrierDismissible: true, // user must tap button!
        builder: (BuildContext context) {
          return AlertDialog(
            title:  Text('${eventData.speaker} '),
            content: SingleChildScrollView(
              child: ListBody(
                children: <Widget>[
                  Image.asset(
                    'assets/images/${eventData.avatar}.png',
                    height: 120,
                  ),
                  Text('Titre ${eventData.subject}'),
                  Text('Speaker ${eventData.speaker}'),
                ],
              ),
            ),
            actions: <Widget>[
              ElevatedButton.icon(
                onPressed: () {},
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
        stream: FirebaseFirestore.instance.collection('events').orderBy('date', descending: true).snapshots(),
        builder: (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return CircularProgressIndicator();
          }
          if (!snapshot.hasData) {
            return Text("Aucune Conference");
          }
          List<Event> events = [];
          snapshot.data!.docs.forEach((data) {
            events.add(Event.fromData(data));
          });
          return ListView.builder(
            itemCount: events.length,
            itemBuilder: (context, index) {
              final event = events[index];
              final avatar = event.avatar;
              final speker = event.speaker;
              final subject = event.subject;
              final Timestamp timestamp = event.timestamp;
              // final String date = DateFormat.yMd().add_jm().format(timestamp.toDate());

              return Card(
                child: ListTile(
                  leading: Image.asset(
                    "assets/images/$avatar.png",
                    height: 50,
                  ),
                  title: Text("$speker - ${DateFormat.yMd().add_jm().format(timestamp.toDate())}"),
                  subtitle: Text('$subject'),
                  trailing: IconButton(
                    icon: Icon(Icons.info),
                    onPressed: () {
                      showEventDetailDialog(event);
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
