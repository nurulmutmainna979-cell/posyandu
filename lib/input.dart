import 'dart:io';

String tanya(String label) {
  stdout.write('$label: ');
  return stdin.readLineSync()?.trim() ?? '';
}

bool tanggalValid(String teks) =>
    RegExp(r'^\d{4}-\d{2}-\d{2}$').hasMatch(teks);