import 'imunisasi_repository.dart';
import 'input.dart';

Map<String, dynamic> inputImunisasi() => {
      'balita': tanya('ID balita'),
      'vaksin': tanya('Jenis vaksin'),
      'tanggal': tanya('Tanggal (YYYY-MM-DD)'),
    };

Future<void> menuImunisasi(ImunisasiRepository repo) async {
  while (true) {
    print('\n=== IMUNISASI ===');
    print('1.Tambah 2.Lihat 3.Ubah 4.Hapus 0.Kembali');
    final pilih = tanya('Pilih');
    if (pilih == '0') break;

    try {
      if (pilih == '1') {
        await repo.tambah(inputImunisasi());
        print('Data tersimpan.');
      } else if (pilih == '2') {
        (await repo.semua()).forEach(print);
      } else if (pilih == '3') {
        final id = tanya('ID yang diubah');
        print('${await repo.ubah(id, inputImunisasi())} data diubah.');
      } else if (pilih == '4') {
        final id = tanya('ID yang dihapus');
        print('${await repo.hapus(id)} data dihapus.');
      }
    } catch (e) {
      print('Gagal: $e');
    }
  }
}