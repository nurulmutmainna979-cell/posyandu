import 'package:mysql_client/mysql_client.dart';

class ImunisasiRepository {
  final MySQLConnection db;
  ImunisasiRepository(this.db);

  Future<void> tambah(Map<String, dynamic> data) async {
    await db.execute(
        'INSERT INTO imunisasi (id_balita, vaksin, tanggal) '
        'VALUES (:balita, :vaksin, :tanggal)',
        data);
  }

  Future<List<Map<String, String?>>> semua() async {
    final hasil = await db.execute('SELECT * FROM imunisasi');
    return hasil.rows.map((b) => b.assoc()).toList();
  }

  Future<BigInt> ubah(String id, Map<String, dynamic> data) async {
    final hasil = await db.execute(
        'UPDATE imunisasi SET id_balita=:balita, vaksin=:vaksin, '
        'tanggal=:tanggal WHERE id=:id',
        {...data, 'id': id});
    return hasil.affectedRows;
  }

  Future<BigInt> hapus(String id) async {
    final hasil =
        await db.execute('DELETE FROM imunisasi WHERE id=:id', {'id': id});
    return hasil.affectedRows;
  }
}