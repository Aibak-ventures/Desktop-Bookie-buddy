import 'package:bookie_buddy_web/core/constants/app_storage_keys.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferenceHelper {
  final SharedPreferences _preferences;

  SharedPreferenceHelper(this._preferences);

  SharedPreferences get instance {
    return _preferences;
  }

  Future<void> clearAll() async {
    await instance.clear();
  }

  Future<void> setShopId(int value) async {
    await instance.setInt(AppStorageKeys.shopId, value);
  }

  int? get getShopId => instance.getInt(AppStorageKeys.shopId);

  Future<void> clearShopId() async {
    await instance.remove(AppStorageKeys.shopId);
  }
}
