import 'dart:async';

import 'package:egzamen_lesson/service/storage_service.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
 @override
  void initState() {
    super.initState();
Future.delayed(Duration(seconds: 3)).then((v){
  if(StorageService.readData(key: 'email')!=null){
    // ignore: use_build_context_synchronously
    Navigator.pushReplacementNamed(context, '/main');
  }else{
     // ignore: use_build_context_synchronously
     Navigator.pushReplacementNamed(context, '/g');
  }
});
  }
  @override
  Widget build(BuildContext context) {
 Timer(Duration(seconds: 5), (){
    Navigator.pushNamedAndRemoveUntil(context,'/g',(_)=>false);
  });
    return Scaffold(
      
      body:  Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
          Image.asset('assets/images/logo.png'),
          ],
        ),
      
    );
  }
}