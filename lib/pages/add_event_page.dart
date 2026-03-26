import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:date_field/date_field.dart';
import 'package:flutter/material.dart';

class AddEventPage extends StatefulWidget {
  const AddEventPage({super.key});

  @override
  State<AddEventPage> createState() => _AddEventPageState();
}

class _AddEventPageState extends State<AddEventPage> {
  final _formkey = GlobalKey<FormState>();
  final confNameControlller = TextEditingController();
  final speakerNameController = TextEditingController();
  DateTime? selectedConfDate = DateTime.now();
  String selectedConfType = 'talk';

  @override
  void dispose() {
    confNameControlller.dispose();
    speakerNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(20),
      child: Form(
        key: _formkey,
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.only(bottom: 10),
              child: TextFormField(
                decoration: const InputDecoration(
                  label: Text('Nom de la conference '),
                  hintText: 'Entrer Nom de la conference',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez entrer un nom de conference';
                  }
                  return null;
                },
                controller: confNameControlller,
              ),
            ),
            Container(
              margin: const EdgeInsets.only(bottom: 10),
              child: TextFormField(
                decoration: const InputDecoration(
                  label: Text('Nom du speaker '),
                  hintText: 'Entrer Nom de la conference',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez entrer un nom du speaker';
                  }
                  return null;
                },
                controller: speakerNameController,
              ),
            ),
            Container(
              margin: const EdgeInsets.only(bottom: 10),
              child: DropdownButtonFormField<String>(
                  items: const [
                    DropdownMenuItem(value: 'talk', child: Text("Talk show")),
                    DropdownMenuItem(value: 'demo', child: Text("demo code")),
                    DropdownMenuItem(value: 'partner', child: Text("partner show"))
                  ],
                  decoration: const InputDecoration(border: OutlineInputBorder()),
                  initialValue: selectedConfType,
                  onChanged: (value) {
                    setState(() {
                      selectedConfType = value!;
                    });
                  }),
            ),
            Container(
              margin: const EdgeInsets.only(bottom: 10),
              child: DateTimeFormField(
                decoration: const InputDecoration(
                  hintStyle: TextStyle(color: Colors.black45),
                  errorStyle: TextStyle(color: Colors.redAccent),
                  suffixIcon: Icon(Icons.event_note),
                  labelText: 'Choisir une date',
                  border: OutlineInputBorder(),
                ),
                mode: DateTimeFieldPickerMode.dateAndTime,
                autovalidateMode: AutovalidateMode.always,
                validator: (e) => (e?.day ?? 0) == 1 ? 'please not the first day ' : null,
                onChanged: (DateTime? value) {
                  setState(() {
                    selectedConfDate = value;
                  });
                },
              ),
            ),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  if (_formkey.currentState!.validate()) {
                    final confName = confNameControlller.text;
                    final speakerName = speakerNameController.text;

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Envoie en cours...")),
                    );
                    FocusScope.of(context).requestFocus(FocusNode());

                    // print('Ajout de la conference  $confName par  $speakerName');
                    // print("conf type $selectedConfType");
                    // print("date $selectedConfDate");

                  //   ajout  dans la base de donnée
                    CollectionReference eventsRef =FirebaseFirestore.instance.collection("events");
                    eventsRef.add(
                      {
                        'speaker':speakerName,
                        'date':selectedConfDate,
                        'subject': confName,
                        'type':selectedConfType,
                        'avatar':'a'
                      }
                    );
                  }
                },
                child: const Text('Envoyer'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
