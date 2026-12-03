// SIMULATED CR-03: unit tests for the AM/PM time slot label.
import 'package:flutter_test/flutter_test.dart';
import 'package:blossom_app/features/customer/screens/booking/booking_screen.dart';

void main() {
  group('CR-03 formatSlotLabel', () {
    test('morning slots show AM', () {
      expect(formatSlotLabel('9:00'), '9:00 AM');
      expect(formatSlotLabel('10:00'), '10:00 AM');
      expect(formatSlotLabel('11:00'), '11:00 AM');
    });

    test('afternoon slots show PM', () {
      expect(formatSlotLabel('1:00'), '1:00 PM');
      expect(formatSlotLabel('2:00'), '2:00 PM');
      expect(formatSlotLabel('3:00'), '3:00 PM');
      expect(formatSlotLabel('4:00'), '4:00 PM');
      expect(formatSlotLabel('5:00'), '5:00 PM');
      expect(formatSlotLabel('6:00'), '6:00 PM');
    });

    test('noon shows PM', () {
      expect(formatSlotLabel('12:00'), '12:00 PM');
    });

    test('stored value is kept as the start of the label', () {
      // The label only adds a suffix, and the raw value saved to Firebase
      // ("1:00") is unchanged, so availability keys still match.
      expect(formatSlotLabel('1:00').startsWith('1:00'), isTrue);
    });

    test('unexpected values are returned unchanged', () {
      expect(formatSlotLabel(''), '');
      expect(formatSlotLabel('abc'), 'abc');
      expect(formatSlotLabel('13:00'), '13:00');
    });
  });
}