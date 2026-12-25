import 'package:posyandu/input.dart';
import 'package:test/test.dart';

void main() {
  test('format tanggal benar diterima', () {
    expect(tanggalValid('2024-03-14'), true);
  });

  test('format tanggal salah ditolak', () {
    expect(tanggalValid('15-03-2024'), false);
  });
}