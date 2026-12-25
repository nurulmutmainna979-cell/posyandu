import 'package:posyandu/imunisasi_repository.dart';
import 'package:posyandu/menu_imunisasi.dart';import 'package:posyandu/menu_penimbangan.dart';
import 'package:posyandu/penimbangan_repository.dart';import 'package:posyandu/balita_repository.dart';
import 'package:posyandu/input.dart';
import 'package:posyandu/kader_repository.dart';
import 'package:posyandu/koneksi.dart';
import 'package:posyandu/menu_balita.dart';
import 'package:posyandu/menu_kader.dart';

Future<void> main() async {
  final db = await bukaKoneksi();
  while (true) {
    print('\n=== POSYANDU ===');
    print('1.Balita 2.Kader 3.Penimbangan 4.Imunisasi 0.Keluar');
    final pilih = tanya('Pilih');
    if (pilih == '0') break;
    if (pilih == '1') await menuBalita(BalitaRepository(db));
    if (pilih == '2') await menuKader(KaderRepository(db));
    if (pilih == '3') await menuPenimbangan(PenimbanganRepository(db));
    if (pilih == '4') await menuImunisasi(ImunisasiRepository(db));
  }
  await db.close();
}