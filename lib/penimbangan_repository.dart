import 'package:mysql_client/mysql_client.dart';

class PenimbanganRepository {
  final MySQLConnection db;
  PenimbanganRepository(this.db);

  Future<void> tambah(Map<String, dynamic> data) async {
    await db.execute(
        'INSERT INTO penimbangan (id_balita, id_kader, tanggal, berat, tinggi) '
        'VALUES (:balita, :kader, :tanggal, :berat, :tinggi)',
        data);
  }

  Future<List<Map<String, String?>>> semua() async {
    final hasil = await db.execute('SELECT * FROM penimbangan');
    return hasil.rows.map((b) => b.assoc()).toList();
  }

  Future<BigInt> ubah(String id, Map<String, dynamic> data) async {
    final hasil = await db.execute(
        'UPDATE penimbangan SET id_balita=:balita, id_kader=:kader, '
        'tanggal=:tanggal, berat=:berat, tinggi=:tinggi WHERE id=:id',
        {...data, 'id': id});
    return hasil.affectedRows;
  }

  Future<BigInt> hapus(String id) async {
    final hasil = await db
        .execute('DELETE FROM penimbangan WHERE id=:id', {'id': id});
    return hasil.affectedRows;
  }
}