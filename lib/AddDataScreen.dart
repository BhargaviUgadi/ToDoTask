import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:todo_tasks/HomeScreen.dart';

class Adddatascreen extends StatefulWidget {
  final String? textList; // optional for add/edit

  const Adddatascreen({Key? key, this.textList}) : super(key: key);

  @override
  State<Adddatascreen> createState() => _AdddatascreenState();
}

class _AdddatascreenState extends State<Adddatascreen> {
  String text = "";
  @override
  void initState() {
    super.initState();
    _taskController = TextEditingController(text: widget.textList ?? "");
  }
  @override
  void dispose() {
    _taskController.dispose();
    super.dispose();
  }

  static TextEditingController _taskController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pink,
        iconTheme: IconThemeData(color: Colors.white),
        title: Text(
          "Create Task",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
        ),
      ),
      body: Column(
        children: [
          SizedBox(height: 30),
          Padding(
            padding: const EdgeInsets.all(13.0),
            child: TextFormField(
              controller: _taskController,
              style: TextStyle(fontSize: 16, color: Colors.black), // typed text style

              decoration: InputDecoration(
                hintText: _taskController.text.isEmpty ? "Enter Task" : "" ,

                hintStyle: TextStyle(color: Colors.grey), // hint style

                border : OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.pink, width: 1.5),
                ),
                focusedBorder:  OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.pink, width: 1.5),
                ),

              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(13.0),
            child: GestureDetector(
              onTap: (){


                text = _taskController.text.toString();

                if(text.isNotEmpty){
                  Navigator.pop(context,_taskController.text.toString());
                  Fluttertoast.showToast(msg: text,toastLength: Toast.LENGTH_SHORT);
                  _taskController.clear();
                }
                else {
                  Fluttertoast.showToast(msg: "please enter the task",toastLength: Toast.LENGTH_SHORT);

                }



              },
              child: Container(
                width: MediaQuery.of(context).size.width,
                height: 60,
                decoration: BoxDecoration(
                  color: Colors.pink,
                  borderRadius: BorderRadius.circular(10)
                ),
                alignment: Alignment.center,
                child: Text("Submit",textAlign: TextAlign.center,style: TextStyle(color: Colors.white,fontWeight: FontWeight.w700,fontSize: 16),)
                ,
              )

              ,
            ),
          )
        ],
      ),
    );
  }
}
