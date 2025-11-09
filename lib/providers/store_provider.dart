import 'package:benecol_flutter/services/apiService.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

import '../services/localStorage.dart';

class StoreProvider with ChangeNotifier { // Provider to handle store, location
  StoreProvider({ Key? key});
  List<Map<String, String>>? _districtData;
  List<Map<String, String>>? get districtData => _districtData;
  List<Map<String, String>>? _areaData;
  List<Map<String, String>>? get areaData => _areaData;
  List<Map<String, String>>? _storeData;
  List<Map<String, String>>? get storeData => _storeData;

  List<Map<String, dynamic>>? _locationData;
  List<Map<String, dynamic>>? get locationData => _locationData;

  bool _isLoadedDistrictData = false;
  bool get isLoadedDistrictData => _isLoadedDistrictData;
  bool _isLoadedAreaData = false;
  bool get isLoadedAreaData => _isLoadedAreaData;
  bool _isLoadedStoreData = false;
  bool get isLoadedStoreData => _isLoadedStoreData;

  bool _isLoadedLocationData = false;
  bool get isLoadedLocationData => _isLoadedLocationData;

  ApiService _api = new ApiService();
  LocalStorageSingleton _localStorageSingleton = LocalStorageSingleton();

  Future<void> loadStores(langId) async {
    // final apiUrl = 'content/store?lang=$langId';

    String idToken = await _localStorageSingleton.getValue('id_token') ?? '';

    final response;
    try{
      EasyLoading.show();
      response = await _api.post(
        langId==2?'location.store':'location.store/en',
        headers: {'Authorization':'Bearer ${idToken}'},
      );
      Map<String, dynamic> data = response['data'];
      List<dynamic> storeListStr = data['list'];
      _storeData = List.generate(
        storeListStr.length, 
        (index) => {
          'value': storeListStr[index]['name']??'',
          'text': storeListStr[index]['name']??''
        }
      );
      _isLoadedStoreData = true;
      notifyListeners();
      EasyLoading.dismiss();
    }catch (e){
      EasyLoading.dismiss();
    }
  }


  Future<void> getNewloadArea(langId) async{
    // final apiUrl = 'content/area?lang=$langId';

    String idToken = await _localStorageSingleton.getValue('id_token') ?? '';

    final response;

    print('langId ===== ${langId}');
    try{
      EasyLoading.show();
      response = await _api.post(
        langId == 2?'location.area':'location.area/en',
        headers: {'Authorization':'Bearer ${idToken}'},
      );
      Map<String, dynamic> data = response['data'];
      List<dynamic> areaListStr = data['list'];
      print('areaListStr == ${areaListStr}');
      _areaData = List.generate(
        areaListStr.length,
        (index) => {
          'value': areaListStr[index]['name']??'',
          'text': areaListStr[index]['name']??''
        }
      );
      _isLoadedAreaData = true;
      notifyListeners();
      EasyLoading.dismiss();
    }catch (e){
      EasyLoading.dismiss();
    }
  }

  Future<void> getNewloadDistrict(langId) async{
    // final apiUrl = 'content/district?lang=$langId';
    String idToken = await _localStorageSingleton.getValue('id_token') ?? '';


    final response;
    try{
      EasyLoading.show();
      response = await _api.post(
        langId==2?'location.district':'location.district/en',
        headers: {'Authorization':'Bearer ${idToken}'},
      );
      Map<String, dynamic> data = response['data'];
      List<dynamic> districtListStr = data['list'];
      _districtData = List.generate(
        districtListStr.length,
        (index) => {
          'id': districtListStr[index]['area_name']??'',
          'value': districtListStr[index]['name']??'',
          'text': districtListStr[index]['name']??''
        }
      );
      _isLoadedDistrictData = true;
      notifyListeners();
      EasyLoading.dismiss();
    }catch (e){
      EasyLoading.dismiss();
    }
  }

  // Future<void> loadLocations(langId) async{
  //   final apiUrl = 'content/locations?lang=$langId';
  //   final response;
  //   try{
  //     EasyLoading.show();
  //     response = await _api.get(apiUrl);
  //     Map<String, dynamic> data = response['data'];
  //     List<dynamic> locationListStr = data['contents'];
  //     _locationData = List.generate(
  //       locationListStr.length,
  //       (index) => {
  //         "shopName": locationListStr[index]['shop_name'],
  //         "shopAddress": locationListStr[index]['shop_address'],
  //         "lat": locationListStr[index]['lat'],
  //         "lng": locationListStr[index]['lng'],
  //         "areaId": locationListStr[index]['area'],
  //         "districtId": locationListStr[index]['district'],
  //         "storeId": locationListStr[index]['store'],
  //       }
  //     );
  //     _isLoadedLocationData = true;
  //     EasyLoading.dismiss();
  //     notifyListeners();
  //   }catch (e){
  //     EasyLoading.dismiss();
  //   }
  // }

  Future<void> getNewloadLocations(langId) async{
    // final apiUrl = 'content/locations?lang=$langId';

    String idToken = await _localStorageSingleton.getValue('id_token') ?? '';

    final response;
    try{
      EasyLoading.show();
      response = await _api.post(
        langId==2?'location.list':'location.list/en',
        headers: {'Authorization':'Bearer ${idToken}'},
      );
      Map<String, dynamic> data = response['data'];
      List<dynamic> locationListStr = data['list'];
      _locationData = List.generate(
          locationListStr.length,
              (index) => {
            "shopName": locationListStr[index]['shop_name'],
            "shopAddress": locationListStr[index]['shop_address'],
            "lat": locationListStr[index]['lat'],
            "lng": locationListStr[index]['lng'],
            "areaId": locationListStr[index]['area'],
            "districtId": locationListStr[index]['district'],
            "storeId": locationListStr[index]['store'],
          }
      );
      _isLoadedLocationData = true;
      EasyLoading.dismiss();
      notifyListeners();
    }catch (e){
      EasyLoading.dismiss();
    }
  }

}