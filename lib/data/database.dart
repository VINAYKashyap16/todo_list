
import 'package:hive_flutter/adapters.dart';

class TodoDatabase{

  List toDoList=[];
  // reference our box
  final _myBox=Hive.box('MyBox');

  // run this method while first time opening the app
  void CreateInitialData() {
    toDoList =[ ['task 1', false],
                ['task 2', false,],

    ];
  }
    // load the data from database

    void loadData(){
      toDoList=_myBox.get("TODOLIST");
    }

    // update database

void updateDataBase(){
    _myBox.put("TODOLIST",toDoList);
  }
}