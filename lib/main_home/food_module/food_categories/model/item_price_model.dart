import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:willcartfood/main_home/food_module/food_categories/model/item_and_price_data_model.dart';

class ItemPriceModel {
  static const String _setItemAndPrice = 'itemAndPrice';
  static Future<void> setItemAndPrice({
    required String id,
    required int item,
    required double price,
  }) async {
    SharedPreferences preferences = await sharedPreferencesGetInstance();
    ItemAndPriceData storedData = await getItemAndPrice();
    if (storedData.data.containsKey(id)) {
      storedData.data[id] = {
        '_item': storedData.data[id]!['_item'] + item,
        '_price': storedData.data[id]!['_price'] + price,
      };
    } else {
      storedData.data[id] = {'_item': item, '_price': price};
    }

    String jsonString = json.encode(storedData.data);
    await preferences.setString(_setItemAndPrice, jsonString);
  }

  static Future<ItemAndPriceData> getItemAndPrice() async {
    SharedPreferences preferences = await sharedPreferencesGetInstance();
    String jsonString = preferences.getString(_setItemAndPrice) ?? '';

    if (jsonString.isEmpty) {
      return ItemAndPriceData({});
    }

    Map<String, dynamic> decodedData = json.decode(jsonString);
    return ItemAndPriceData.fromJson(decodedData);
  }

  static Future<SharedPreferences> sharedPreferencesGetInstance() async {
    return await SharedPreferences.getInstance();
  }

  static Future<void> clearAllData() async {
    SharedPreferences preferences = await sharedPreferencesGetInstance();
    await preferences.remove(_setItemAndPrice);
  }
}
