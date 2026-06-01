import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefsService {
  final SharedPreferences _prefs;

  SharedPrefsService(this._prefs);

  // مفتاح التحقق من أول مرة
  static const String _firstRunKey = 'is_first_run';

  // هل دي أول مرة يفتح التطبيق؟
  bool isFirstRun() {
    return _prefs.getBool(_firstRunKey) ?? true;
  }

  // خلاص مابقتش أول مرة
  Future<void> setFirstRunCompleted() async {
    await _prefs.setBool(_firstRunKey, false);
  }

  // تقدر تضيف هنا حاجات تانية زي حجم الخط أو الثيم
}
