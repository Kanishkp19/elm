import 'package:flutter_test/flutter_test.dart';
import 'package:unit114/core/state/ending_resolver.dart';

void main() {
  group('EndingResolver', () {
    test('resolves Ending A when all evidence including Sam family is selected', () {
      final all = {
        'ray_dob',
        'ray_gps',
        'ray_texts',
        'ray_dashcam',
        'ellen_canal',
        'ellen_final_clip',
        'ellen_illness',
        'ellen_coverup',
        'sam_father',
        'sam_complicit',
      };
      expect(EndingResolver.resolve(all), equals('a'));
    });

    test('resolves Ending B when some Ray/Ellen evidence is omitted but Sam family is included', () {
      final partial = {
        'ray_dob',
        'ray_gps',
        'ellen_canal',
        'sam_father',
      };
      expect(EndingResolver.resolve(partial), equals('b'));
    });

    test('resolves Ending C when Sam family evidence is excluded', () {
      final noSam = {
        'ray_dob',
        'ray_gps',
        'ray_texts',
        'ray_dashcam',
        'ellen_canal',
        'ellen_final_clip',
        'ellen_illness',
        'ellen_coverup',
      };
      expect(EndingResolver.resolve(noSam), equals('c'));
    });
  });
}
