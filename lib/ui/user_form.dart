import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e_commerce/const/AppColors.dart';
import 'package:e_commerce/ui/bottom_nav.dart';
import 'package:e_commerce/widgets/customButton.dart';
import 'package:e_commerce/widgets/uihelper.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class UserForm extends StatefulWidget {
  @override
  State<UserForm> createState() => _UserFormState();
}

class _UserFormState extends State<UserForm> {
  TextEditingController _nameController = TextEditingController();
  TextEditingController _phoneController = TextEditingController();
  TextEditingController _dobController = TextEditingController();
  TextEditingController _genderController = TextEditingController();
  TextEditingController _ageController = TextEditingController();
  List<String> gender = ["Male", "Female", "Other"];

  Future<void> _selectDateFromPicker(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(DateTime.now().year - 20),
      firstDate: DateTime(DateTime.now().year - 30),
      lastDate: DateTime(DateTime.now().year),
    );
    if (picked != null)
      setState(() {
        _dobController.text = "${picked.day}/ ${picked.month}/ ${picked.year}";
      });
  }

  sendUserData() async {
    final FirebaseAuth _auth = FirebaseAuth.instance;
    var currentUser = _auth.currentUser;

    CollectionReference _userCollectionRef = FirebaseFirestore.instance
        .collection('user-form-data');
    return _userCollectionRef
        .doc(currentUser!.email)
        .set({
          'name': _nameController.text,
          'phone': _phoneController.text,
          'dob': _dobController.text,
          'gender': _genderController.text,
          'age': _ageController.text,
        })
        .then(
          (value) => Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => BottomNav()),
          ),
        )
        .catchError(
          (error) => Fluttertoast.showToast(msg: 'Something went wrong $error'),
        );
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(height: 40),
                Text(
                  'Submit the form to continue.',
                  style: TextStyle(fontSize: 22, color: AppColors.deep_orange),
                ),
                Text(
                  'We will not share your information with anyone.',
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                ),
                SizedBox(height: 40),
                myTextField('Name', TextInputType.name, _nameController),
                SizedBox(height: 30),
                myTextField(
                  'Phone Number',
                  TextInputType.phone,
                  _phoneController,
                ),
                SizedBox(height: 30),
                TextField(
                  controller: _dobController,
                  readOnly: true,
                  decoration: InputDecoration(
                    hintText: 'Date of Birth',
                    hintStyle: TextStyle(
                      fontSize: 14,
                      color: Color(0xFF414041),
                    ),
                    enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Color(0xFFE4E7EB)),
                    ),
                    focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: AppColors.deep_orange),
                    ),
                    suffixIcon: IconButton(
                      onPressed: () => _selectDateFromPicker(context),
                      icon: Icon(Icons.calendar_month_outlined),
                    ),
                  ),
                ),

                SizedBox(height: 30),
                TextField(
                  controller: _genderController,
                  readOnly: true,
                  decoration: InputDecoration(
                    hintText: 'choose your gender',
                    hintStyle: TextStyle(
                      fontSize: 14,
                      color: Color(0xFF414041),
                    ),
                    enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Color(0xFFE4E7EB)),
                    ),
                    focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: AppColors.deep_orange),
                    ),

                    suffixIcon: DropdownButton(
                      items: gender.map((String items) {
                        return DropdownMenuItem(
                          value: items,
                          child: Text(items),
                          onTap: () {
                            setState(() {
                              _genderController.text = items;
                            });
                          },
                        );
                      }).toList(),
                      onChanged: (_) {},
                    ),
                  ),
                ),

                SizedBox(height: 30),

                myTextField('Age', TextInputType.number, _ageController),

                SizedBox(height: 100),

                customButton('Submit', () {
                  sendUserData();
                }),
                SizedBox(height: 20),
                SizedBox(
                  width: 400,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey,
                      elevation: 3,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Text(
                      'Back',
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
