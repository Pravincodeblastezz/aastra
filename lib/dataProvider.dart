import 'package:flutter/cupertino.dart';

class DataProvider extends ChangeNotifier {
   List<Map<String, String>> _data = [];


   List<Map<String, String>>  get data => _data;

   addData (String name) {
     _data.add({'name': name});
     notifyListeners();
   }
}