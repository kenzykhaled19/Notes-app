import 'package:flutter/material.dart';
import 'package:serachfeature/alex_app.dart';
import 'package:serachfeature/db/helper.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  DbHelper.instance.getDbInstance();
  runApp(const AlexApp());
}
