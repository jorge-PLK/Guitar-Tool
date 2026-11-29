import 'package:flutter_test/flutter_test.dart';
import 'package:toneforge/shell/snapshot.dart';

void main() {
  const quiet = Duration(milliseconds: 20);
  const poll = Duration(milliseconds: 5);

  test('se asienta cuando no quedan peticiones en vuelo', () async {
    var n = 3;
    final sw = Stopwatch()..start();
    final ok = await waitUntilSettled(
      () => n > 0 ? n-- : 0,
      quiet: quiet,
      poll: poll,
      cap: const Duration(seconds: 5),
    );
    expect(ok, isTrue);
    expect(sw.elapsed, lessThan(const Duration(seconds: 2)));
  });

  test('una petición nueva reinicia la calma', () async {
    final seq = [0, 0, 1, 0, 0, 0, 0, 0, 0];
    var i = 0;
    final ok = await waitUntilSettled(
      () => i < seq.length ? seq[i++] : 0,
      quiet: quiet,
      poll: poll,
      cap: const Duration(seconds: 5),
    );
    expect(ok, isTrue);
    expect(i, greaterThan(6));
  });

  test('alcanza el tope y devuelve false', () async {
    final ok = await waitUntilSettled(
      () => 1,
      quiet: quiet,
      poll: poll,
      cap: const Duration(milliseconds: 60),
    );
    expect(ok, isFalse);
  });
}
