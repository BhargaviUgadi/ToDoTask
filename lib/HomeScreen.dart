import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import 'AddDataScreen.dart';

class Homescreen extends StatefulWidget {
  final String? text; // Accept value

  const Homescreen({Key? key, this.text}) : super(key: key);

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  String? displayText;
  late bool _isVisible = false;
  late List<String> textList =[] ;

  dynamic updatedText ;
  var result ="";
  @override
  void initState() {
    super.initState();
    displayText = widget.text ?? "";

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pink,
        title: Text(
          "Task Sheet",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
        ),      ),
      floatingActionButton: FloatingActionButton(onPressed: () async {
         result = await Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => Adddatascreen()),
        );
         setState(() {
           displayText = result;
           if(result.isNotEmpty ){
             _isVisible = true;
           }
           else{
             _isVisible = false;
           }
           textList.add(displayText!);
           print(textList);
         });

        },backgroundColor: Colors.pink,
      child: Icon(Icons.add,color: Colors.white,),),
      body: Column(
        children: [
          Visibility(
            visible: _isVisible ,
            child: Expanded(
              child: ListView.builder(
              
                itemCount: textList.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(14.0),
                    child: Container(
              
                      width: MediaQuery.of(context).size.width,
                      height: 60,
                     decoration : BoxDecoration(
                        border: Border.all(color: Colors.pink,width: 1.5,),
                            borderRadius: BorderRadius.circular(10)
                      ),
                      alignment: Alignment.centerLeft,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
              
                          children: [
              
                            Text(
                              textList[index],style: TextStyle(fontSize: 16,fontWeight: FontWeight.w700,),textAlign: TextAlign.left,),
                            Spacer(),
                            GestureDetector(
                              onTap: () async {
                                final updatedText = await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => Adddatascreen(textList: textList[index]),
                                  ),
                                );
              
                                if (updatedText != null && updatedText.toString().isNotEmpty) {
                                  setState(() {
                                    textList[index] = updatedText; // update specific value
                                  });
              
                                  Fluttertoast.showToast(msg: "Task Updated");
                                }
                              },
              
                                child: Icon(Icons.edit,color: Colors.pink,)),
                            SizedBox(width: 10,),
              
                            GestureDetector(
                              onTap: (){
                                setState(() {
                                  textList.removeAt(index);
                                  if(textList.length <= 0 ){
                                    _isVisible = false;

                                  }
                                  print(textList);
                                });
              
                                Fluttertoast.showToast(msg: "delete",toastLength: Toast.LENGTH_SHORT);
              
                              },
                                child: Icon(Icons.delete,color: Colors.pink,))
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          Visibility(
              visible: !_isVisible,
              child: Expanded(
                child: Center(
                    child: Text("No Task Created",style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500),)),
              ))
        ],
      ),
    
    );
  }
}
