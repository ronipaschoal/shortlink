import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shortlink/ui/tokens/sl_color.dart';

void main() {
  group('SlBrandColors', () {
    const brand = SlBrandColors();

    test('exposes the documented hex values', () {
      expect(brand.lightest, const Color(0xFFF5EAFF));
      expect(brand.lighter, const Color(0xFFDCB7FF));
      expect(brand.light, const Color(0xFFB85DF8));
      expect(brand.base, const Color(0xFF9000F4));
      expect(brand.dark, const Color(0xFF7800CD));
      expect(brand.darker, const Color(0xFF590099));
      expect(brand.darkest, const Color(0xFF340057));
    });

    test('operator[] resolves each named key', () {
      expect(brand['lightest'], brand.lightest);
      expect(brand['lighter'], brand.lighter);
      expect(brand['light'], brand.light);
      expect(brand['base'], brand.base);
      expect(brand['dark'], brand.dark);
      expect(brand['darker'], brand.darker);
      expect(brand['darkest'], brand.darkest);
    });

    test('operator[] falls back to base for an unknown key', () {
      expect(brand['unknown'], brand.base);
    });
  });

  group('SlActionColors', () {
    const action = SlActionColors();

    test('exposes the documented hex values', () {
      expect(action.base, const Color(0xFF9000F4));
      expect(action.hover, const Color(0xFF7800CD));
      expect(action.pressed, const Color(0xFF590099));
      expect(action.disabled, const Color(0xFFB4B4C0));
      expect(action.focus, const Color(0xFF340057));
    });

    test('operator[] resolves each named key', () {
      expect(action['base'], action.base);
      expect(action['hover'], action.hover);
      expect(action['pressed'], action.pressed);
      expect(action['disabled'], action.disabled);
      expect(action['focus'], action.focus);
    });

    test('operator[] falls back to base for an unknown key', () {
      expect(action['unknown'], action.base);
    });
  });

  group('SlNeutralColors', () {
    const neutral = SlNeutralColors();

    test('exposes the documented hex values', () {
      expect(neutral.n00, const Color(0xFFFFFFFF));
      expect(neutral.n05, const Color(0xFFF9F9FA));
      expect(neutral.n10, const Color(0xFFECECEE));
      expect(neutral.n20, const Color(0xFFD0D0D7));
      expect(neutral.n30, const Color(0xFFB4B4C0));
      expect(neutral.n40, const Color(0xFF9191A1));
      expect(neutral.n60, const Color(0xFF69697C));
      expect(neutral.n70, const Color(0xFF515162));
      expect(neutral.n80, const Color(0xFF36364A));
      expect(neutral.n90, const Color(0xFF1D1D30));
      expect(neutral.n95, const Color(0xFF060613));
    });

    test('operator[] resolves each named index', () {
      expect(neutral[00], neutral.n00);
      expect(neutral[05], neutral.n05);
      expect(neutral[10], neutral.n10);
      expect(neutral[20], neutral.n20);
      expect(neutral[30], neutral.n30);
      expect(neutral[40], neutral.n40);
      expect(neutral[60], neutral.n60);
      expect(neutral[70], neutral.n70);
      expect(neutral[80], neutral.n80);
      expect(neutral[90], neutral.n90);
      expect(neutral[95], neutral.n95);
    });

    test('operator[] falls back to n95 for an unknown index', () {
      expect(neutral[999], neutral.n95);
    });
  });

  group('SlColors', () {
    test('exposes the semantic and structural colors', () {
      expect(SlColors.transparent, const Color(0x00000000));
      expect(SlColors.positive, const Color(0xFF197700));
      expect(SlColors.negative, const Color(0xFFD32F2F));
      expect(SlColors.warning, const Color(0xFFF57C00));
      expect(SlColors.info, const Color(0xFF0288D1));
      expect(SlColors.brand, isA<SlBrandColors>());
      expect(SlColors.action, isA<SlActionColors>());
      expect(SlColors.neutral, isA<SlNeutralColors>());
    });
  });
}
