import 'package:egzamen_lesson/gen/assets.gen.dart';

abstract class GetStartedState {}

class GetStartedInitialState extends GetStartedState {
  List<Map> data = [
    {
      "image" : Assets.images.robo.path,
      "title" : "Easy time Managment",
      "description" : "With management based on priority and daily tasks, it will give you convenience in managing and determining the tasks that must be done first "
    },
     {
      "image" : Assets.images.people.path,
      "title" : "Easy time Managment",
      "description" : "With management based on priority and daily tasks, it will give you convenience in managing and determining the tasks that must be done first "
    },
     {
      "image" : Assets.images.sms.path,
      "title" : "Easy time Managment",
      "description" : "With management based on priority and daily tasks, it will give you convenience in managing and determining the tasks that must be done first "
    }
  ];
}