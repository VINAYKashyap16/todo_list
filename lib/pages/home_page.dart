import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:todo_list/data/database.dart';
import 'package:todo_list/utlis/dialog_box.dart';
import'package:todo_list/utlis/todo_tile.dart';


class HomePage extends StatefulWidget {
  HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
{
  //reference the hive box
  final _myBox=Hive.box('MyBox');
  TodoDatabase db=TodoDatabase();
@override
 void initState() {

  // first time ever opening the app, create default data
        if(_myBox.get("TODOLIST")==null){
          db.CreateInitialData();
        }
        else{
          db.loadData();
        }

    // TODO: implement initState
    super.initState();

    setState(() {

    });
  }


    final _controller=TextEditingController();
  List toDoList = [
    ['task1', false],
    ['task2', false]
  ];

  void checkBoxChanged(bool ?value,
      int index){
    setState(() {
      db.toDoList[index][1]=!db.toDoList[index][1];
    });
    db.updateDataBase();
  }

  void saveNewTask(){
    setState(() {
     db. toDoList.add([_controller.text,false]);
      _controller.clear();
    });
    db.updateDataBase();
    Navigator.of(context).pop();
  }
  void deleteFunction(int index){
    setState(() {
      db.toDoList.removeAt(index);
    });
    db.updateDataBase();

  }

  void createNewTask() {
    showDialog(context: context,
        builder: (builder) {
          return DialogBox(
            controller: _controller,
            onSave: saveNewTask,
            onCancel: ()=>Navigator.of(context).pop(),
          );

        }
    );
  }
    @override
    Widget build(BuildContext context) {
      return Scaffold(
          backgroundColor: Colors.yellow[200],
          appBar: AppBar(
            backgroundColor: Colors.yellow[500],
            title:Center(child:Text('To-Do list'),
            ),
            elevation: 0,
          ),

          floatingActionButton: FloatingActionButton(
            onPressed: createNewTask,
            child: Icon(Icons.add),

          ),
          body: ListView.builder(itemCount: db.toDoList.length,
              itemBuilder: (context, index) {
                return TodoTile(taskName: db.toDoList[index][0],
                  taskCompleted: db.toDoList[index][1],
                  onChanged: (value) => checkBoxChanged(value, index),
                  deleteFunction: (context)=> deleteFunction(index),
                );
              }
          )
      );
    }
  }

