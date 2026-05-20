import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stellarc/controllers/app_settings.dart';

void main() {
  setUp(() {
    // the fake storage before each test
    SharedPreferences.setMockInitialValues({});
  });

  test('default font size is 16 if nothing stored', () async {
    final settings = AppSettings();
    await Future.delayed(Duration(milliseconds: 50)); // wait for async load
    expect(settings.fontSize, 16);
  });

  test('updateFontSize sets new size and notifies listeners', () async {
    final settings = AppSettings();
    bool notified = false;
    settings.addListener(() {
      notified = true;
    });

    settings.updateFontSize(20);
    await Future.delayed(Duration(milliseconds: 50)); // wait for async save

    expect(settings.fontSize, 20);
    expect(notified, true);
  });

  test('loadFontSize reads stored value', () async {
    SharedPreferences.setMockInitialValues({'fontSize': 18});
    final settings = AppSettings();
    await Future.delayed(Duration(milliseconds: 50)); // wait for _loadFontSize
    expect(settings.fontSize, 18);
  });
}