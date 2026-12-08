import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class AddDataFirestore extends StatelessWidget {
  AddDataFirestore({super.key});

final _name = TextEditingController();
final _age = TextEditingController();
final _course = TextEditingController();
Future<void> _submit(BuildContext context) async{
  try{
    await FirebaseFirestore.instance.collection("students").add({
      "Name" : _name.text,
      "Age" : _age.text,
      "Course" : _course.text,
    });
    _name.clear();
    _age.clear();
    _course.clear();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Added Successfully")));
  }
  catch(e){
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("$e")));
  }
}

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: Text("Add Data"),),
      body: Column(
        children: [
          TextField(
            controller: _name,
            decoration: InputDecoration(
              labelText: 'Name'
            ),
          ),
          SizedBox(height: 10,),
          TextField(
            controller: _age,
            decoration: InputDecoration(
              labelText: 'Age'
            ),
          ),
          SizedBox(height: 10,),
          TextField(
            controller: _course,
            decoration: InputDecoration(
              labelText: 'course'
            ),
          ),
          SizedBox(height: 20,),
          SizedBox(height: 55,width: double.infinity,
          child: ElevatedButton(onPressed: () => _submit(context), child: Text("Submit")),
          ),
        ],
      ),
    );
  }
}
