import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/constants/app_constants.dart';

abstract class LocalStorageService {
  Future<void> saveUserData(String userId, Map<String, dynamic> userData);
  Future<Map<String, dynamic>?> getUserData(String userId);
  Future<void> clearUserData(String userId);

  Future<List<String>> getRecentSearches(String userId);
  Future<void> addToRecentSearches(String userId, String searchQuery);
  Future<void> clearRecentSearches(String userId);

  Future<bool> isOnboardingCompleted();
  Future<void> setOnboardingCompleted(bool completed);

  Future<void> saveCachedData(String key, Map<String, dynamic> data);
  Future<Map<String, dynamic>?> getCachedData(String key);
  Future<void> clearCachedData(String key);
}

class LocalStorageServiceImpl implements LocalStorageService {
  late SharedPreferences _prefs;
  bool _initialized = false;

  Future<void> _ensureInitialized() async {
    if (!_initialized) {
      _prefs = await SharedPreferences.getInstance();
      _initialized = true;
    }
  }

  @override
  Future<void> saveUserData(
    String userId,
    Map<String, dynamic> userData,
  ) async {
    await _ensureInitialized();
    final key = '${AppConstants.userDataKey}_$userId';
    await _prefs.setString(key, jsonEncode(userData));
  }

  @override
  Future<Map<String, dynamic>?> getUserData(String userId) async {
    await _ensureInitialized();
    final key = '${AppConstants.userDataKey}_$userId';
    final data = _prefs.getString(key);
    if (data != null) {
      return jsonDecode(data) as Map<String, dynamic>;
    }
    return null;
  }

  @override
  Future<void> clearUserData(String userId) async {
    await _ensureInitialized();
    final key = '${AppConstants.userDataKey}_$userId';
    await _prefs.remove(key);
  }

  @override
  Future<List<String>> getRecentSearches(String userId) async {
    await _ensureInitialized();
    final key = '${AppConstants.recentSearchesKey}_$userId';
    final searches = _prefs.getStringList(key) ?? [];
    return searches;
  }

  @override
  Future<void> addToRecentSearches(String userId, String searchQuery) async {
    await _ensureInitialized();
    final key = '${AppConstants.recentSearchesKey}_$userId';
    final searches = await getRecentSearches(userId);

    // Remove if already exists
    searches.remove(searchQuery);

    // Add to beginning
    searches.insert(0, searchQuery);

    // Keep only the most recent searches
    if (searches.length > AppConstants.maxRecentSearches) {
      searches.removeRange(AppConstants.maxRecentSearches, searches.length);
    }

    await _prefs.setStringList(key, searches);
  }

  @override
  Future<void> clearRecentSearches(String userId) async {
    await _ensureInitialized();
    final key = '${AppConstants.recentSearchesKey}_$userId';
    await _prefs.remove(key);
  }

  @override
  Future<bool> isOnboardingCompleted() async {
    await _ensureInitialized();
    return _prefs.getBool(AppConstants.onboardingCompletedKey) ?? false;
  }

  @override
  Future<void> setOnboardingCompleted(bool completed) async {
    await _ensureInitialized();
    await _prefs.setBool(AppConstants.onboardingCompletedKey, completed);
  }

  @override
  Future<void> saveCachedData(String key, Map<String, dynamic> data) async {
    await _ensureInitialized();
    await _prefs.setString(key, jsonEncode(data));
  }

  @override
  Future<Map<String, dynamic>?> getCachedData(String key) async {
    await _ensureInitialized();
    final data = _prefs.getString(key);
    if (data != null) {
      return jsonDecode(data) as Map<String, dynamic>;
    }
    return null;
  }

  @override
  Future<void> clearCachedData(String key) async {
    await _ensureInitialized();
    await _prefs.remove(key);
  }
}
