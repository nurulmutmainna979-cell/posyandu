import 'input.dart';
import 'penimbangan_repository.dart';

Map<String, dynamic> inputTimbang() => {
      'balita': tanya('ID balita'),
      'kader': tanya('ID kader'),
      'tanggal': tanya('Tanggal (YYYY-MM-DD)'),
      'berat': tanya('Berat (kg), contoh 12.5'),
      'tinggi': tanya('Tinggi (cm), contoh 85.5'),
    };

Future<void> menuPenimbangan(PenimbanganRepository repo) async {
  while (true) {
    print('\n=== PENIMBANGAN ===');
    print('1.Tambah 2.Lihat 3.Ubah 4.Hapus 0.Kembali');
    final pilih = tanya('Pilih');
    if (pilih == '0') break;

    try {
      if (pilih == '1') {
        await repo.tambah(inputTimbang());
        print('Data tersimpan.');
      } else if (pilih == '2') {
        (await repo.semua()).forEach(print);
      } else if (pilih == '3') {
        final id = tanya('ID yang diubah');
        print('${await repo.ubah(id, inputTimbang())} data diubah.');
      } else if (pilih == '4') {
        final id = tanya('ID yang dihapus');
        print('${await repo.hapus(id)} data dihapus.');
      }
    } catch (e) {
      print('Gagal: $e');
    }
  }
}