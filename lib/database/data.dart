import 'package:hive_flutter/adapters.dart';

class tododata {
  List<dynamic> toDoList = [];
  //reference
  final _myBox = Hive.box('mybox');

  //first data show on screen
  void createFirstData() {
    toDoList = [
      ['Gym'],
      ['Running'],
    ];
  }

  //Load data
  void loadData() {
    toDoList = _myBox.get("TODOLIST");
  }

  //update data
  void updatedata() {
    _myBox.put("TODOLIST", toDoList);
  }
}
