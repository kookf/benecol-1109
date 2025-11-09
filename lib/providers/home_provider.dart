import 'dart:developer';

import 'package:benecol_flutter/config/config.dart';
import 'package:benecol_flutter/models/banner.dart';
import 'package:benecol_flutter/services/apiService.dart';
import 'package:flutter/material.dart';

class HomeProvider with ChangeNotifier {
  HomeProvider({ Key? key});

  ApiService _api = new ApiService();
  late List<SingleBanner> homeBanners = [];


  Map<String, dynamic> _urlPic = {};
  get urlPic => _urlPic;

  void resetHomeBanners(){
    homeBanners = [];
  }

  // Future<bool> fetchHomeBanner(int langId) async {
  //   resetHomeBanners();
  //   try {
  //     final response = await _api.get('content/home?lang=$langId');
  //     List<dynamic> banners = response['data']['contents'];
  //     int totalBanner = banners.length;
  //     homeBanners = new List<SingleBanner>.generate(totalBanner , (index){
  //       String bannerImage = banners[index]['images'][0]['path'];
  //       String bannerTitle = banners[index]['description'][0]['title'];
  //       String bannerSubTitle = banners[index]['description'][0]['sub_title'];
  //       Map<String, dynamic> bannerData = {
  //         "imagePath": bannerImage,
  //         "title": bannerTitle,
  //         "subTitle": bannerSubTitle,
  //       };
  //       return new SingleBanner.fromJSON(bannerData);
  //     });
  //     notifyListeners();
  //     return true;
  //   }catch (e){
  //     return false;
  //   }
  // }
  /// 强制更新
  Future newfetchUpdatePop(int langId) async {

    try {
      final response = await
      _api.post(
          langId==2?'platform.version':'platform.version/en'
      );

      Map listMap = response['data'];
      notifyListeners();
      return listMap;
    }catch (e){
      return false;
    }
  }

  /// 启动图
  Future newFetchSplash(int langId) async{
    try {
      final response = await
      _api.post(
          langId==2?'platform.load':'platform.load/en'
      );

      _urlPic = response['data'];
      notifyListeners();
    }catch (e){
      return false;
    }
  }


  Future<bool> newfetchHomeBanner(int langId) async {
    resetHomeBanners();
    try {
      final response = await
      _api.post(
      langId==2?'platform.home':'platform.home/en'
      );

      List<dynamic> banners = response['data']['list'];
      int totalBanner = banners.length;
      homeBanners = new List<SingleBanner>.generate(totalBanner , (index){
        String bannerImage = '${imageApiUrl}${banners[index]['pic']}';
        String bannerTitle = banners[index]['title'];
        // String bannerSubTitle = banners[index]['description'][0]['sub_title'];
        Map<String, dynamic> bannerData = {
          "imagePath": bannerImage,
          "title": bannerTitle,
          "subTitle": 'bannerSubTitle',
        };
        return new SingleBanner.fromJSON(bannerData);
      });
      notifyListeners();
      return true;
    }catch (e){
      return false;
    }
  }

  late bool _isShownHomeAds = false;
  get isShownHomeAds => _isShownHomeAds;
  late String _homeAdsImage = '';

  void resetHomeAdsImage(){
    _homeAdsImage = '';
  }

  // Future<String> fetchHomeAds(int langId) async {
  //   resetHomeAdsImage();
  //   try {
  //     //content/page?key=home-ad&lang=
  //     String pageKey = 'home-ad';
  //     String apiUrl = 'content/page?key=$pageKey&lang=$langId';
  //     final response = await _api.get(apiUrl);
  //     Map<String, dynamic> contents = response['data']['contents'];
  //     String imgPath = contents['articles'][0]['images'][0]['path']??'';
  //     _homeAdsImage = imgPath;
  //     _isShownHomeAds = true;
  //     // log(imgPath);
  //     notifyListeners();
  //     return _homeAdsImage;
  //   }catch (e){
  //     // log(e.toString());
  //     return '';
  //   }
  // }

  Future<List> fetchNewHomeAds(int langId) async {
    resetHomeAdsImage();
    try {
      final response = await _api.post(
        langId == 2? 'platform.ad':'platform.ad/en',
      );
      Map<String, dynamic> contents = response['data'];
      // String imgPath = contents['list'][0]['pic']??'';
      // _homeAdsImage = imgPath;
      List listMap = contents['list'];
      _isShownHomeAds = true;
      // log(imgPath);
      notifyListeners();
      return listMap;
    }catch (e){
      // log(e.toString());
      return [];
    }
  }
}