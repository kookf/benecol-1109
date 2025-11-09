import 'package:benecol_flutter/models/faq.dart';
import 'package:benecol_flutter/services/apiService.dart';
import 'package:benecol_flutter/services/notificationService.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'dart:convert';

import '../services/localStorage.dart';

class SettingProvider with ChangeNotifier{
  SettingProvider({ Key? key });
  ApiService _api = new ApiService();

  /* app minimum version */
  int? _appMinVersion;
  get appMinVersion => _appMinVersion;

  Future<void> getAppMinimumVersion() async{
    try{
      final response = await _api.get('content/version');
      final version = response["version"];
      _appMinVersion = int.parse(version);
    }catch (e){
      // print('[SettingProvider] e $e');
    }
  }

  /* userPointRecordList */
  List<Map<String, dynamic>> _clauseContents = [];
  get clauseContents => _clauseContents;

  late bool notificationStatus = false;
  void getNotificationStatus() async{
    PermissionStatus status = await NotificationService.getNotificationStatus();
    if(status == PermissionStatus.granted){
      notificationStatus = true;
    }else{
      notificationStatus = false;
    }
    notifyListeners();
  }

  /* FAQ Section */
  late List<FAQ> faqList = [];
  void resetFaqList(){
    faqList = [];
  }
  Future<void> fetchFAQ(int langId) async{
    resetFaqList();
    try {
      final response = await _api.get('content/faq?lang=$langId');
      List<dynamic> faqs = response['data']['contents']['articles'];
      int totalFaqs = faqs.length;
      faqList = new List<FAQ>.generate(totalFaqs , (index){
        String title = faqs[index]['title'];
        String content = faqs[index]['paragraphs'];
        Map<String, dynamic> faqData = {
          "title": title,
          "content": content,
        };
        return new FAQ.fromJSON(faqData);
      });
      notifyListeners();
    }catch (e){
      print(e);
    }
  }

  Future<void> newfetchFAQ(int langId) async{
    resetFaqList();

    LocalStorageSingleton _localStorageSingleton = LocalStorageSingleton();

    String idToken = await _localStorageSingleton.getValue('id_token') ?? '';


    try {
      final response = await _api.post(
        langId==2? 'platform.faq':'platform.faq/en',
        headers: {'Authorization':'Bearer ${idToken}'},
      );
      List<dynamic> faqs = response['data']['list'];
      int totalFaqs = faqs.length;
      faqList = new List<FAQ>.generate(totalFaqs , (index){
        String title = faqs[index]['title'];
        String content = faqs[index]['body'];
        Map<String, dynamic> faqData = {
          "title": title,
          "content": content,
        };
        return new FAQ.fromJSON(faqData);
      });
      notifyListeners();
    }catch (e){
      print(e);
    }
  }

  /* Privacy Police Section */
  late List<Map<dynamic, dynamic>> privacyList = [];
  void resetPrivacyList(){
    privacyList = [];
  }

  Future<void> fetchPrivacy(int langId) async{
    resetPrivacyList();
    try {
      final response = await _api.get('content/privacy-policy?lang=$langId');
      List<dynamic> privacys = response['data']['contents']['articles'];
      int totalPrivacys = privacys.length;
      privacyList = new List<Map<dynamic, dynamic>>.generate(totalPrivacys , (index){
        String title = privacys[index]['title'];
        String content = privacys[index]['paragraphs'];
        Map<String, dynamic> privacyData = {
          "title": title,
          "content": content,
        };
        return privacyData;
      });
      notifyListeners();
    }catch (e){
      print(e);
    }
  }

  Future<void> newfetchPrivacy(int langId) async{
    resetPrivacyList();

    LocalStorageSingleton _localStorageSingleton = LocalStorageSingleton();

    String idToken = await _localStorageSingleton.getValue('id_token') ?? '';


    try {
      final response = await _api.post(
        langId==2? 'platform.privacys':'platform.privacys/en',
        headers: {'Authorization':'Bearer ${idToken}'},
      );
      List<dynamic> privacys = response['data']['list'];
      int totalPrivacys = privacys.length;
      privacyList = new List<Map<dynamic, dynamic>>.generate(totalPrivacys , (index){
        String title = privacys[index]['title'];
        String content = privacys[index]['body'];
        Map<String, dynamic> privacyData = {
          "title": title,
          "content": content,
        };
        return privacyData;
      });
      notifyListeners();
    }catch (e){
      print(e);
    }
  }

  /* Legal Notice Section */
  late List<Map<dynamic, dynamic>> legalNoticeList = [];
  void resetLegalNoticeList(){
    legalNoticeList = [];
  }
  Future<void> fetchLegalNotice(int langId) async{
    resetLegalNoticeList();
    try {
      final response = await _api.get('content/legal-notice?lang=$langId');
      List<dynamic> legalNotices = response['data']['contents']['articles'];
      int totalLegalNotice = legalNotices.length;
      legalNoticeList = new List<Map<dynamic, dynamic>>.generate(
        totalLegalNotice, 
        (index){
          String title = legalNotices[index]['title'];
          String content = legalNotices[index]['paragraphs'];
          Map<String, dynamic> legalNoticeData = {
            "title": title,
            "content": content,
        };
        return legalNoticeData;
      });
      notifyListeners();
    }catch (e){
    }
  }


  Future<void> newfetchLegalNotice(int langId) async{

    resetLegalNoticeList();

    LocalStorageSingleton _localStorageSingleton = LocalStorageSingleton();

    String idToken = await _localStorageSingleton.getValue('id_token') ?? '';

    try {
      final response = await _api.post(
       langId==2?'platform.legals':'platform.legals/en',
        headers: {'Authorization':'Bearer ${idToken}'},
      );
      List<dynamic> legalNotices = response['data']['list'];
      int totalLegalNotice = legalNotices.length;
      legalNoticeList = new List<Map<dynamic, dynamic>>.generate(
          totalLegalNotice,
              (index){
            String title = legalNotices[index]['title'];
            String content = legalNotices[index]['body'];
            Map<String, dynamic> legalNoticeData = {
              "title": title,
              "content": content,
            };
            return legalNoticeData;
          });
      notifyListeners();
    }catch (e){
    }
  }

  /* Email Section */
  Future<bool> sendEmail(sendObj) async{

    LocalStorageSingleton _localStorageSingleton = LocalStorageSingleton();

    String idToken = await _localStorageSingleton.getValue('id_token') ?? '';


    try{
      final response = await _api.post(
        // 'content/email',
        'contact.create',
        sendObj: sendObj,
        headers: {'Authorization':'Bearer ${idToken}'},
      );
      print(  'json encode ==== ${json.encode(sendObj)}');
      print( response,);

      return true;
    }catch (e){
      return false;
    }
  }

  Future<void> getClauseContents(BuildContext context, String langId) async {
    // String apiUrl = 'content/page?key=clause&lang=$langId';
    LocalStorageSingleton _localStorageSingleton = LocalStorageSingleton();

    String idToken = await _localStorageSingleton.getValue('id_token') ?? '';


    Map<String, dynamic> result = {};
    final response;
    var responseData;
    try{
      EasyLoading.show();
      response = await _api.post(
        langId=='2'?'platform.clause':'platform.clause/en',
        headers: {'Authorization':'Bearer ${idToken}'},
      );
      // result['success'] = (response['errors'] == false);
      if(response['code'] == 200){
        var _resContents = response['data']['list'];
        for(int i = 0; i < _resContents.length; i++){
          Map<String, dynamic> _content = {
            'title': _resContents[i]['title'],
            'paragraphs': _resContents[i]['body']
          };
          _clauseContents.add(_content);
        }
      }else{
        _clauseContents = [];
      }
      notifyListeners();
      EasyLoading.dismiss();
    }catch (e){
      _clauseContents = [];
      notifyListeners();
      EasyLoading.dismiss();
    }
  }
}