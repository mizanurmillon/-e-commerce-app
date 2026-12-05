import 'package:e_commerce/const/AppColors.dart';
import 'package:e_commerce/ui/login_screen.dart';
import 'package:flutter/material.dart';

class SplahScreen extends StatefulWidget {

  const SplahScreen({super.key});

  @override
  State<SplahScreen> createState() => _SplahScreenState();
}

class _SplahScreenState extends State<SplahScreen> {

  @override
  void initState() {
    Future.delayed(Duration(seconds: 3),(){
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginScreen()));
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.deep_orange,
      body: Center(
       child: Column(
         mainAxisAlignment: MainAxisAlignment.center,
         children: [
           Text("E-commerce" , style:TextStyle(
             fontSize: 44,
             color: Colors.white,
             fontWeight: FontWeight.bold
           )),
           SizedBox(height: 20,),
           CircularProgressIndicator(
             color: Colors.white,
           )
         ]
       ),
      ),
    );
  }
}