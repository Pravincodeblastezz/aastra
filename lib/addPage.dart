import 'package:aastra/dataProvider.dart';
import 'package:aastra/displayPage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class addPage extends StatefulWidget {
  const addPage({super.key});

  @override
  State<addPage> createState() => _addPageState();
}

class _addPageState extends State<addPage> {
  TextEditingController nameController = TextEditingController();

  onSubmit()
  async{
    await Provider.of<DataProvider>(context, listen: false).addData(nameController.text);
    Navigator.push(context, MaterialPageRoute(builder: (context) => Displaypage()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("ADD PAGE"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: TextField(
                controller: nameController,
                decoration: InputDecoration(labelText: "Enter Name"),
              ),
            ),
            SizedBox(height: 20,),
            ElevatedButton(onPressed: onSubmit, child: Text("Save")),

          ],
        ),
      ),
    );
  }
}
