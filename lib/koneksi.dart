import 'package:mysql_client/mysql_client.dart';

Future<MySQLConnection> bukaKoneksi() async {
  final db = await MySQLConnection.createConnection(
    host: '127.0.0.1',
    port: 3306,
    userName: 'posyandu',
    password: 'posyandu123',
    databaseName: 'db_posyandu',
    secure: false,
  );
  await db.connect();
  return db;
}