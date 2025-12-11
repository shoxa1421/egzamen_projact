import 'package:egzamen_lesson/screens/home_screens/home_screen.dart';
import 'package:egzamen_lesson/screens/home_screens/kalender_screen.dart';
import 'package:egzamen_lesson/screens/home_screens/profile_screen.dart';
import 'package:flutter/material.dart';

abstract class MainState {}

class MainIntialState extends MainState {
  int currentIndex;
  List<Widget> pages = [HomeScreen(), KalenderScreen(), ProfileScreen()];
  MainIntialState({this.currentIndex = 0});
}
