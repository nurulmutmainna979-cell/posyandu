import 'package:mysql_client/mysql_client.dart';

class BalitaRepository {
  final MySQLConnection db;
  BalitaRepository(this.db);

  Future<void> tambah(Map<String, dynamic> data) async {
    await db.execute(
      'INSERT INTO balita (nama, tgl_lahir, jk, nama_ibu) '
      'VALUES (:nama, :tgl, :jk, :ibu)',
      data,
    );
  }

  Future<List<Map<String, String?>>> semua() async {
    final hasil = await db.execute('SELECT * FROM balita');
    return hasil.rows.map((b) => b.assoc()).toList();
  }

  Future<BigInt> ubah(String id, Map<String, dynamic> data) async {
    final hasil = await db.execute(
      'UPDATE balita SET nama=:nama, tgl_lahir=:tgl, '
      'jk=:jk, nama_ibu=:ibu WHERE id=:id',
      {...data, 'id': id},
    );
    return hasil.affectedRows;
  }

  Future<BigInt> hapus(String id) async {
    final hasil = await db.execute(
      'DELETE FROM balita WHERE id=:id',
      {'id': id},
    );
    return hasil.affectedRows;
  }
}