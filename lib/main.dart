import 'package:aastra/addPage.dart';
import 'package:aastra/dataProvider.dart';
import 'package:aastra/displayPage.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(create: (_) => DataProvider(),
    child: MyApp(),)
  );
}

class MyApp extends StatelessWidget{

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(
      home: Displaypage(),
    );
  }
}

