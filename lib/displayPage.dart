
import 'package:aastra/addPage.dart';
import 'package:aastra/dataProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Displaypage extends StatefulWidget {
  const Displaypage({super.key});

  @override
  State<Displaypage> createState() => _DisplaypageState();
}

class _DisplaypageState extends State<Displaypage> {

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DataProvider>(context);

    return Scaffold(
      body: ListView.builder(itemCount: provider.data.length, itemBuilder: (context, index) {
        return ListTile(
          title: Text(provider.data[index]['name'] ?? ''),
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: ()=> {
          Navigator.push(context, MaterialPageRoute(builder: (context) => addPage()))
        },
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );

  }
}
