import 'package:flutter_test/flutter_test.dart';
import 'package:kuis_mola2/helper.dart';

void main() {
  group('formatSalam', () {
    test('mengembalikan "Halo, <nama>" untuk input nama normal', () {
      expect(formatSalam('Bachtiar'), 'Halo, Bachtiar');
    });

    test('melempar ArgumentError jika nama kosong', () {
      expect(() => formatSalam(''), throwsArgumentError);
    });
  });
}
