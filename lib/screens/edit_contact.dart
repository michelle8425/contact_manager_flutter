// import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class EditContact extends StatefulWidget {
  final Map<dynamic, dynamic> contact;
  final dynamic contactKey;

  const EditContact({
    required this.contact,
    required this.contactKey,
    super.key,
  });

  @override
  State<EditContact> createState() => _EditContactState();
}

class _EditContactState extends State<EditContact> {
  late TextEditingController nameController;
  late TextEditingController phoneController;
  late TextEditingController addressController;
  late TextEditingController emailController;
  bool isFormValid = false;

  final Box contactsBox = Hive.box('contacts');

  @override
  void initState() {
    super.initState();
    nameController =
        TextEditingController(text: widget.contact["name"]);
    phoneController =
        TextEditingController(text: widget.contact["number"]);
    addressController =
        TextEditingController(text: widget.contact["address"]);
    emailController =
        TextEditingController(text: widget.contact["email"]);
  }

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    addressController.dispose();
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Edit Contact"),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.elliptical(30, 10),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: nameController,
              onChanged: (_){
                setState(() {
                  isFormValid = 
                    nameController.text.isNotEmpty &&
                    phoneController.text.length == 10;
                });
              },
              keyboardType: TextInputType.name,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Name*",
              ),
            ),
            SizedBox(height: 10),

            TextField(
              controller: phoneController,
              onChanged: (_){
                setState(() {
                  isFormValid = 
                    nameController.text.isNotEmpty &&
                    phoneController.text.length == 10;
                });
              },
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Phone no.*",
              ),
            ),
            SizedBox(height: 10),

            TextField(
              controller: addressController,
              keyboardType: TextInputType.streetAddress,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Address",
              ),
            ),
            SizedBox(height: 10),

            TextField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Email",
              ),
            ),
            SizedBox(height: 20),

            Center(
              child: ElevatedButton(
                onPressed: () {
                  if (!isFormValid) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content:
                            Text("Please enter the required details"),
                      ),
                    );
                    return;
                  }
                  else{
                    contactsBox.put(
                    widget.contactKey,
                    {
                      "name": nameController.text,
                      "number": phoneController.text,
                      "address": addressController.text,
                      "email": emailController.text,
                    },
                  );

                  Navigator.pop(context);
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                ),
                child: Text("UPDATE"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
