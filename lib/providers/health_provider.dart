
import 'package:benecol_flutter/services/apiService.dart';
import 'package:benecol_flutter/services/localStorage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

class HealthProvider with ChangeNotifier { // Provider to handle health
  ApiService _api = new ApiService();
  LocalStorageSingleton _localStorageSingleton = LocalStorageSingleton();
  HealthProvider({ Key? key });

  List<Map<String, dynamic>> _news = [];
  get news => _news;

  // Future<void> getNews(BuildContext context, String langId) async {
  //   void resetNews(){
  //     _news = [];
  //     notifyListeners();
  //   }
  //   String apiUrl = 'content/news?lang=$langId';
  //   Map<String, dynamic> result = {};
  //   final response;
  //   var responseData;
  //   resetNews();
  //   try{
  //     EasyLoading.show();
  //     response = await _api.get(
  //       apiUrl
  //     );
  //     result['success'] = (response['errors'] == false);
  //     if(!!result['success']){
  //       var _contents = response['data']['contents'];
  //       for(int i = 0; i < _contents.length; i++){
  //         var _content = _contents[i];
  //         if(!(_content['description'].isEmpty)){
  //           var _description = _content['description'][0];
  //           var _title = _description['title'];
  //           var _images = [];
  //           bool _skip = true;
  //           for(int i = 0; i < _content['images'].length; i++){
  //             _images.add(_content['images'][i]['path']);
  //             _skip = false;
  //           }
  //           String _openLink = '';
  //           if(_images.length == 0){
  //             _openLink = _description['description'];
  //             _skip = false;
  //           }
  //           if(!_skip){
  //             news.add({
  //               "title": _title,
  //               "images": _images,
  //               "open": _openLink
  //             });
  //           }
  //         }
  //       }
  //     }else{
  //       _news = [];
  //     }
  //     notifyListeners();
  //     EasyLoading.dismiss();
  //   }catch (e){
  //     _news = [];
  //     notifyListeners();
  //     EasyLoading.dismiss();
  //   }
  // }

  Future<void> newgetNews(BuildContext context, String langId) async {

    void resetNews(){
      _news = [];
      notifyListeners();
    }

    LocalStorageSingleton _localStorageSingleton = LocalStorageSingleton();

    String idToken = await _localStorageSingleton.getValue('id_token') ?? '';

    // String apiUrl = 'content/news?lang=$langId';
    Map<String, dynamic> result = {};
    final response;
    var responseData;
    resetNews();
    try{
      EasyLoading.show();
      response = await _api.post(

         langId == '2'?'news.list':'news.list/en',
        headers: {'Authorization':'Bearer ${idToken}'},
        // sendObj: {'id':productId},
        sendObj: {'news_type':'1','page':'1','page_size':'100000'},
      );

      if(response['code'] == 200){
        var _contents = response['data']['list'];
        for(int i = 0; i < _contents.length; i++){
          var _content = _contents[i];
          if(!(_content.isEmpty)){
            // var _description = _content['description'][0];
            var _title = _content['title'];
            var _id = _content['id'];
            // var _images = [];
            // bool _skip = true;
            // for(int i = 0; i < _content['images'].length; i++){
            //   _images.add(_content['images'][i]['path']);
            //   _skip = false;
            // }
            String _openLink = '';
            // if(_images.length == 0){
            //   _openLink = _content['description'];
            //   _skip = false;
            // }
            // if(!_skip){
              news.add({
                "title": _title,
                "images": '_images',
                "open": _openLink,
                "id":_id,
              });
            // }
          }
        }
      }else{
        _news = [];
      }
      notifyListeners();
      EasyLoading.dismiss();
    }catch (e){
      _news = [];
      notifyListeners();
      EasyLoading.dismiss();
    }
  }


  List<Map<String, dynamic>> _tips = [];
  get tips => _tips;

  // Future<void> getTips(BuildContext context, String langId) async {
  //   void resetTips(){
  //     _tips = [];
  //     notifyListeners();
  //   }
  //   String apiUrl = 'content/tips?lang=$langId';
  //   Map<String, dynamic> result = {};
  //   final response;
  //   var responseData;
  //   resetTips();
  //   try{
  //     EasyLoading.show();
  //     response = await _api.get(
  //       apiUrl
  //     );
  //     result['success'] = (response['errors'] == false);
  //     if(!!result['success']){
  //       var _contents = response['data']['contents'];
  //       var _content = _contents[0];
  //       var _sections = _content['sections'];
  //       for(int i = 0; i < _sections.length; i++){
  //         var _description = _sections[i]['description'][0];
  //         var _title = _description['title'];
  //         var _tipContent = _description['description'];
  //         _tips.add({
  //           "title": _title,
  //           "content": _tipContent
  //         });
  //       }
  //     }else{
  //       _tips = [];
  //     }
  //     notifyListeners();
  //     EasyLoading.dismiss();
  //   }catch (e){
  //     _tips = [];
  //     notifyListeners();
  //     EasyLoading.dismiss();
  //   }
  // }

  Future<void> newgetTips(BuildContext context, String langId) async {
    void resetTips(){
      _tips = [];
      notifyListeners();
    }

    LocalStorageSingleton _localStorageSingleton = LocalStorageSingleton();

    String idToken = await _localStorageSingleton.getValue('id_token') ?? '';

    print('object2');
    // String apiUrl = 'content/tips?lang=$langId';
    Map<String, dynamic> result = {};
    final response;
    var responseData;
    resetTips();
    try{
      EasyLoading.show();
      response = await _api.post(
          langId=='2'?'news.list':'news.list/en',
        headers: {'Authorization':'Bearer ${idToken}'},
        // sendObj: {'id':productId},
        sendObj: {'news_type':'2','page':'1','page_size':'100000'},
      );
      // result['success'] = (response['errors'] == false);
      print('object1');
      if(response['code'] == 200 ){
        var _contents = response['data']['list'];
        // var _content = _contents[0];
        // var _sections = _content['sections'];
        for(int i = 0; i < _contents.length; i++){
          // var _description = _contents[i]['description'][0];
          var _description = _contents[i];
          var _title = _description['title'];
          var _id = _description['id'];

          print('111111111111111===$_tips');


          // var _tipContent = _description['description'];
          _tips.add({
            "title": _title,
            "content": _id
          });
          print('111111111111111===$_tips');
        }
      }else{
        _tips = [];
      }
      notifyListeners();
      EasyLoading.dismiss();
    }catch (e){
      _tips = [];
      notifyListeners();
      EasyLoading.dismiss();
    }
  }


  List<Map<String, dynamic>> _chols = [];
  get chols => _chols;

  // Future<void> getChols(BuildContext context, String langId) async {
  //   void resetChols(){
  //     _chols = [];
  //     notifyListeners();
  //   }
  //   String apiUrl = 'content/cholesterol?lang=$langId';
  //   Map<String, dynamic> result = {};
  //   final response;
  //   var responseData;
  //   resetChols();
  //   try{
  //     EasyLoading.show();
  //     response = await _api.get(
  //       apiUrl
  //     );
  //     result['success'] = (response['errors'] == false);
  //     if(!!result['success']){
  //       var _contents = response['data']['contents'];
  //       var _content = _contents[0];
  //       var _sections = _content['sections'];
  //       for(int i = 0; i < _sections.length; i++){
  //         var _description = _sections[i]['description'][0];
  //         var _title = _description['title'];
  //         var _cholsContent = _description['description'];
  //         _chols.add({
  //           "title": _title,
  //           "content": _cholsContent
  //         });
  //       }
  //     }else{
  //       _chols = [];
  //     }
  //     notifyListeners();
  //     EasyLoading.dismiss();
  //   }catch (e){
  //     _chols = [];
  //     notifyListeners();
  //     EasyLoading.dismiss();
  //   }
  // }

  Future<void> newgetChols(BuildContext context, String langId) async {
    void resetChols(){
      _chols = [];
      notifyListeners();
    }

    print('1_chols');
    LocalStorageSingleton _localStorageSingleton = LocalStorageSingleton();

    String idToken = await _localStorageSingleton.getValue('id_token') ?? '';

    // String apiUrl = 'content/cholesterol?lang=$langId';
    Map<String, dynamic> result = {};
    final response;
    var responseData;
    resetChols();
    try{
      EasyLoading.show();
      response = await _api.post(
        langId=='2'?'news.list':'news.list/en',
        headers: {'Authorization':'Bearer ${idToken}'},
        // sendObj: {'id':productId},
        sendObj: {'news_type':'3','page':'1','page_size':'100000'},
      );
      print('2_chols');
      // result['success'] = (response['errors'] == false);
      if(response['code'] == 200){
        print('3_chols');
        var _contents = response['data']['list'];
        print('4_chols');
        print('4 ===== ${response}');
        // var _content = _contents[0];
        // var _sections = _content['sections'];
        for(int i = 0; i < _contents.length; i++){
          // var _description = _sections[i]['description'][0];
          var _title = _contents[i]['title'];
          var _cholsContent = _contents[i]['id'];
          _chols.add({
            "title": _title,
            "content": _cholsContent
          });
        }
      }else{
        _chols = [];
      }
      notifyListeners();
      EasyLoading.dismiss();
    }catch (e){
      _chols = [];
      notifyListeners();
      EasyLoading.dismiss();
    }
  }
}