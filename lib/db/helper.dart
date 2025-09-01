import 'dart:async';
import 'dart:io';

import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';

import 'package:serachfeature/db/db_constants.dart';
import 'package:sqflite/sqflite.dart';

class DbHelper {
  DbHelper._(); //private named constructor
  static final DbHelper instance = DbHelper._();

  //get db path
  //Location of the database file
  Future<String> _getDbPath() async {
    String path = await getDatabasesPath(); //sqflite package  in pubspec.yaml
    return join(path, DbConstants.dbName);   //path is a sperator to determine which platform it is running on
  }

//anther location for the database file
  //This is used to store the database in the external storage
  // Future<String> getExternalDbPath() async {
  //   Directory dir=  await  getApplicationCacheDirectory();  //because of the path_provider package in pubspec.yaml
  //   return join(dir.path, DbConstants.dbName);
  // }

  
  Future<Database> getDbInstance() async {
    String path = await _getDbPath();  
    return await openDatabase( //if database does not exist, it will create a new one and if it exists, it will open the existing one and you can make all the operations on it
      // if i used opendatabadereadonly, it will create a new database if it does not exist and will open the existing one in read-only mode
      path,
      version: DbConstants.dbVersion,
      onConfigure: _onConfigure,
      onCreate: _onCreate,  //only executed when the database is created for the first time
      onOpen: _onOpen,
      onUpgrade: _onUpgrade,
      onDowngrade: _onDowngrade,
      singleInstance: true,
    );
  }



  FutureOr<void> _onConfigure(Database db) {
    print('Configuring database...');
  }


  FutureOr<void> _onCreate(Database db, int version) {   //executed only when the database is empty
    print('Creating database tables...');
    try {
      String sql =
          'create table ${DbConstants.tableName} (${DbConstants.columnId} integer primary key autoincrement, ${DbConstants.columnTitle} text not null, ${DbConstants.columnContent} text not null, ${DbConstants.columnCreatedAt} text not null, ${DbConstants.columnUpdatedAt} text)';
      db.execute(sql);
    } on DatabaseException catch (e) {
      print('DatabaseException $e');
    }
  }

  FutureOr<void> _onOpen(Database db) {
    print('Opening database...');
  }

  FutureOr<void> _onUpgrade(Database db, int oldVersion, int newVersion) {
    print('Upgrading database from version $oldVersion to $newVersion...');
  }

  FutureOr<void> _onDowngrade(Database db, int oldVersion, int newVersion) {
    print('Downgrading database from version $oldVersion to $newVersion...');
  }
}
