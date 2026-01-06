import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AddContact extends StatefulWidget {
  const AddContact({super.key});
  @override
  State<AddContact> createState() => _AddState();
}

class _AddState extends State<AddContact> {
  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  bool isFormValid = false;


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
        title: Text("Add Contacts"),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.elliptical(30, 10)
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              keyboardType:TextInputType.name,
              onChanged:(_){
                setState(() {
                  isFormValid =
                    nameController.text.isNotEmpty &&
                    phoneController.text.length == 10;
                });
              },
              controller: nameController,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Name*",
                hintText: "firstname_",
                hintStyle: TextStyle(color: CupertinoColors.inactiveGray),
            ),
            ),
            SizedBox(height: 10),

            TextField(
              keyboardType:TextInputType.phone,
              onChanged:(_){
                setState(() {
                  isFormValid =
                    nameController.text.isNotEmpty &&
                    phoneController.text.length == 10;
                });
              },
              inputFormatters: [
                LengthLimitingTextInputFormatter(10),
                FilteringTextInputFormatter.digitsOnly
              ],
              controller: phoneController,
              decoration: InputDecoration(
                labelText: "Phone no.*",
                hintText: "10_digits",
                hintStyle: TextStyle(color: CupertinoColors.inactiveGray),
                border: OutlineInputBorder(),
              ), 
            ),
            SizedBox(height: 10),
            

            TextField(
              keyboardType:TextInputType.streetAddress,
              controller: addressController,
              decoration: InputDecoration(
                labelText: "Address",
                hintText: "#street_number_pincode",
                hintStyle: TextStyle(color: CupertinoColors.inactiveGray),
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),

            TextField(
              keyboardType:TextInputType.emailAddress,
              controller: emailController,
              decoration: InputDecoration(
                labelText: "Email",
                hintText: "add@email.com",
                hintStyle: TextStyle(color: CupertinoColors.inactiveGray),
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            
            Center(
              child: 
            ElevatedButton(
              onPressed: () {
                if(!isFormValid){
                  ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Please enter the required details"))
                  );
                }
                else{
                   String name = nameController.text;
                String phone = phoneController.text;
                String address = addressController.text;
                String email = emailController.text;
                
                Map<String, String> newContact = {
                  "name": name,
                  "number": phone,
                  "address": address,
                  "email": email,
                };
                Navigator.pop(context, newContact);
                }
              },
  
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white38), 
              child: Text("SAVE"),
              ), 
            ),  
          ],
        ),
        ),
    );
  }
}

