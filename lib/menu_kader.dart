import 'input.dart';
import 'kader_repository.dart';

Map<String, dynamic> inputKader() => {
      'nama': tanya('Nama kader'),
      'hp': tanya('No. HP'),
    };

Future<void> menuKader(KaderRepository repo) async {
  while (true) {
    print('\n=== DATA KADER ===');
    print('1.Tambah 2.Lihat 3.Ubah 4.Hapus 0.Kembali');
    final pilih = tanya('Pilih');
    if (pilih == '0') break;

    try {
      if (pilih == '1') {
        await repo.tambah(inputKader());
        print('Data tersimpan.');
      } else if (pilih == '2') {
        (await repo.semua()).forEach(print);
      } else if (pilih == '3') {
        final id = tanya('ID yang diubah');
        print('${await repo.ubah(id, inputKader())} data diubah.');
      } else if (pilih == '4') {
        final id = tanya('ID yang dihapus');
        print('${await repo.hapus(id)} data dihapus.');
      }
    } catch (e) {
      print('Gagal: $e');
    }
  }
}