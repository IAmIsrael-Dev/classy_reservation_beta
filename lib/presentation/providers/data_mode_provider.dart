import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum DataMode { mock, firebase }

final dataModeProvider = StateNotifierProvider<DataModeNotifier, DataMode>((
  ref,
) {
  return DataModeNotifier();
});

class DataModeNotifier extends StateNotifier<DataMode> {
  static const String _dataModeKey = 'data_mode';

  DataModeNotifier() : super(DataMode.mock) {
    _loadDataMode();
  }

  Future<void> _loadDataMode() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedMode = prefs.getString(_dataModeKey);

      if (savedMode != null) {
        state = DataMode.values.firstWhere(
          (mode) => mode.toString() == savedMode,
          orElse: () => DataMode.mock,
        );
      }
    } catch (e) {
      // If SharedPreferences fails, default to mock mode
      state = DataMode.mock;
    }
  }

  Future<void> setDataMode(DataMode mode) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_dataModeKey, mode.toString());
      state = mode;
    } catch (e) {
      // If saving fails, still update the state
      state = mode;
    }
  }

  bool get isMockMode => state == DataMode.mock;
  bool get isFirebaseMode => state == DataMode.firebase;

  String get currentModeText =>
      state == DataMode.mock ? 'Mock Data' : 'Live Data';
  String get toggleModeText =>
      state == DataMode.mock ? 'Switch to Live Data' : 'Switch to Mock Data';
}
