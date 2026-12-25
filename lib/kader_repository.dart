import 'package:mysql_client/mysql_client.dart';

class KaderRepository {
  final MySQLConnection db;
  KaderRepository(this.db);

  Future<void> tambah(Map<String, dynamic> data) async {
    await db.execute(
        'INSERT INTO kader (nama, no_hp) VALUES (:nama, :hp)', data);
  }

  Future<List<Map<String, String?>>> semua() async {
    final hasil = await db.execute('SELECT * FROM kader');
    return hasil.rows.map((b) => b.assoc()).toList();
  }

  Future<BigInt> ubah(String id, Map<String, dynamic> data) async {
    final hasil = await db.execute(
        'UPDATE kader SET nama=:nama, no_hp=:hp WHERE id=:id',
        {...data, 'id': id});
    return hasil.affectedRows;
  }

  Future<BigInt> hapus(String id) async {
    final hasil =
        await db.execute('DELETE FROM kader WHERE id=:id', {'id': id});
    return hasil.affectedRows;
  }
}