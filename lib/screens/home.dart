import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'add_contact.dart';
import 'edit_contact.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final Box contactsBox = Hive.box('contacts');

  void _goToAddContact() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => AddContact()),
    );

    if (result != null) {
      contactsBox.add(result);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: _goToAddContact,
        backgroundColor: Colors.blueGrey,
        child: const Icon(Icons.add),
      ),

      appBar: AppBar(
        title: const Text("Contacts"),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.elliptical(30, 10),
          ),
        ),
      ),

      body: ValueListenableBuilder(
        valueListenable: contactsBox.listenable(),
        builder: (context, Box box, _) {
          var contacts = box.values.toList();

          return ListView.builder(
            itemCount: contacts.length,
            itemBuilder: (context, index) {
              final contactKey = box.keyAt(index);

              return Dismissible(
                key: Key(contactKey.toString()),

                confirmDismiss: (direction) async {
                  return await showDialog<bool>(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        title: const Text("Are you sure you want to delete?"),
                        content:
                            const Text("This action cannot be undone"),
                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.of(context).pop(false);
                            },
                            child: const Text("Cancel"),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.of(context).pop(true);
                            },
                            child: const Text("Delete"),
                          ),
                        ],
                      );
                    },
                  );
                },

                onDismissed: (direction) {
                  if (direction == DismissDirection.endToStart) {
                    contactsBox.delete(contactKey);
                  }
                },

                child: InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => EditContact(
                          contact: contacts[index],
                          contactKey: contactKey,
                        ),
                      ),
                    );
                  },

                  child: Container(
                    margin: const EdgeInsets.all(13),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.blueGrey[300],
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 8,
                        ),
                      ],
                    ),

                    child: Row(
                      children: [
                        const CircleAvatar(
                          backgroundColor: Colors.teal,
                        ),
                        const SizedBox(width: 15),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            Text(contacts[index]["name"]!),
                            const SizedBox(height: 5),
                            Text(contacts[index]["number"]!),
                          ],
                        ),
                      ],
                    ),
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
