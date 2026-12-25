import 'balita_repository.dart';
import 'input.dart';

Map<String, dynamic> inputBalita() => {
      'nama': tanya('Nama balita'),
      'tgl': tanya('Tanggal lahir (YYYY-MM-DD)'),
      'jk': tanya('Jenis kelamin (L/P)').toUpperCase(),
      'ibu': tanya('Nama ibu'),
    };

Future<void> menuBalita(BalitaRepository repo) async {
  while (true) {
    print('\n=== DATA BALITA ===');
    print('1.Tambah 2.Lihat 3.Ubah 4.Hapus 0.Keluar');
    final pilih = tanya('Pilih');
    if (pilih == '0') break;

    try {
      if (pilih == '1') {
        await repo.tambah(inputBalita());
        print('Data tersimpan.');
      } else if (pilih == '2') {
        (await repo.semua()).forEach(print);
      } else if (pilih == '3') {
        final id = tanya('ID yang diubah');
        print('${await repo.ubah(id, inputBalita())} data diubah.');
      } else if (pilih == '4') {
        final id = tanya('ID yang dihapus');
        print('${await repo.hapus(id)} data dihapus.');
      }
    } catch (e) {
      print('Gagal: $e');
    }
  }
}