import 'dart:developer';
import 'dart:io';
import 'dart:math';
import 'package:benecol_flutter/config/config.dart';
import 'package:benecol_flutter/providers/auth_provider.dart';
import 'package:benecol_flutter/providers/home_provider.dart';
import 'package:benecol_flutter/screens/home/widgets/home_banner.dart';
import 'package:benecol_flutter/screens/home/widgets/home_menu.dart';
import 'package:benecol_flutter/util/size.dart';
import 'package:benecol_flutter/util/utils.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:package_info/package_info.dart';
import 'package:get/get.dart';

import 'custom_dialog.dart';
class Body extends StatelessWidget {
  Body({ Key? key }) : super(key: key);
  String _registrationId = '';

  Future<void> fetchHomeBanner(BuildContext context, int langId) async {
    EasyLoading.show();
    await context.read<HomeProvider>().newfetchHomeBanner(langId);
    EasyLoading.dismiss();
  }

  Future<void> fetchUpdatePop(BuildContext context, int langId) async {
    EasyLoading.show();

    PackageInfo _packageInfo = await PackageInfo.fromPlatform();
    String _appName = _packageInfo.appName;
    String _packageName = _packageInfo.packageName;
    String _version = _packageInfo.version;
    /// https://play.google.com/store/apps/details?id=app.benecol.benecolapp 谷歌市场链接
    /// https://apps.apple.com/us/app/id925970802 苹果市场链接
    print('_version === ${_version}');
    Map picList = await context.read<HomeProvider>().newfetchUpdatePop(langId);
    if(Platform.isIOS){
      int comparisonResult = compareVersion(_version, picList['apple']);
      if(comparisonResult < 0){
        /// 當前版本小與最新版本，去更新
        Get.dialog(CustomDialog(urlString: 'https://apps.apple.com/us/app/id925970802',));
      }

      // print('apple ==== ${picList['apple']}');
      // if(_version == picList['apple']){
      //   print('当前最新版本');
      //   return;
      // }
      //  Get.dialog(CustomDialog(urlString: 'https://apps.apple.com/us/app/id925970802',));

    }else{
      int comparisonResult = compareVersion(_version, picList['android']);
      if(comparisonResult < 0){
        /// 當前版本小與最新版本，去更新
        Get.dialog(CustomDialog(
          urlString:
          'https://play.google.com/store/apps/details?id=app.benecol.benecolapp',
        ),barrierDismissible: false);
      }
      // if(_version == picList['android']){
      //   print('当前最新版本');
      //   return;
      // }
      // Get.dialog(CustomDialog(urlString: 'https://play.google.com/store/apps/details?id=app.benecol.benecolapp',));
      // print('android ==== ${picList['android']}');
    }
    EasyLoading.dismiss();
  }

  int compareVersion(String version1, String version2) {
    List<String> parts1 = version1.split('.');
    List<String> parts2 = version2.split('.');

    int maxLength = parts1.length > parts2.length ? parts1.length : parts2.length;

    for (int i = 0; i < maxLength; i++) {
      int part1 = i < parts1.length ? int.parse(parts1[i]) : 0;
      int part2 = i < parts2.length ? int.parse(parts2[i]) : 0;

      if (part1 < part2) {
        return -1;
      } else if (part1 > part2) {
        return 1;
      }
    }

    return 0;
  }


  // Future<void> fetchHomeAds(BuildContext context, int langId) async {
  //   bool _isShownHomeAds = context.read<HomeProvider>().isShownHomeAds;
  //   if(_isShownHomeAds) return;
  //   EasyLoading.show();
  //   String homeAdsImg = await context.read<HomeProvider>().fetchHomeAds(langId);
  //   EasyLoading.dismiss();
  //   if(homeAdsImg != ''){
  //     Navigator.push(context,
  //       PageRouteBuilder(
  //         opaque: false, // set to false
  //         transitionDuration: Duration(milliseconds: 200),
  //         transitionsBuilder: (context, animation, secondaryAnimation, child) {
  //           const begin = Offset(0.0, 1.0);
  //           const end = Offset.zero;
  //           final tween = Tween(begin: begin, end: end);
  //           final offsetAnimation = animation.drive(tween);
  //           return SlideTransition(
  //             position: offsetAnimation,
  //             child: child,
  //           );
  //         },
  //         pageBuilder: (_, __, ___) {
  //           return Container(
  //             padding: EdgeInsets.symmetric(horizontal: 30),
  //             color: Colors.black.withOpacity(0.8),
  //             width: MediaQuery.of(context).size.width,
  //             // height: SizeConfig.screenHeight,
  //               height: double.infinity,
  //             child: Column(
  //               crossAxisAlignment: CrossAxisAlignment.center,
  //               mainAxisAlignment: MainAxisAlignment.center,
  //               children: [
  //                 Stack(
  //                   children: [
  //                     Image.network(homeAdsImg),
  //                     Positioned(
  //                       top: 5.0,
  //                       right: 5.0,
  //                       child: GestureDetector(
  //                         onTap: (){
  //                             Navigator.of(context).pop();
  //                         },
  //                         child: Align(
  //                             alignment: Alignment.topRight,
  //                             child: CircleAvatar(
  //                             radius: 14.0,
  //                             backgroundColor: Colors.black.withOpacity(0.8),
  //                             child: Icon(Icons.close, color: Colors.grey),
  //                           ),
  //                         ),
  //                       ),
  //                     ),
  //                   ]
  //                 ),
  //               ]
  //             )
  //           );
  //         },
  //       ),
  //     );
  //   }
  // }

  Future<void> fetchNewHomeAds(BuildContext context, int langId) async {
    bool _isShownHomeAds = context.read<HomeProvider>().isShownHomeAds;
    if(_isShownHomeAds) return;
    EasyLoading.show();
    // String homeAdsImg = await context.read<HomeProvider>().fetchNewHomeAds(langId);
    List picList = await context.read<HomeProvider>().fetchNewHomeAds(langId);
    EasyLoading.dismiss();
    if(picList.isNotEmpty){
      Navigator.push(context,
        PageRouteBuilder(
          opaque: false, // set to false
          transitionDuration: Duration(milliseconds: 200),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            const begin = Offset(0.0, 1.0);
            const end = Offset.zero;
            final tween = Tween(begin: begin, end: end);
            final offsetAnimation = animation.drive(tween);
            return SlideTransition(
              position: offsetAnimation,
              child: child,
            );
          },
          pageBuilder: (_, __, ___) {
            return Container(
                padding: EdgeInsets.symmetric(horizontal: 30),
                color: Colors.black.withOpacity(0.8),
                width: MediaQuery.of(context).size.width,
                // height: SizeConfig.screenHeight,
                height: double.infinity,
                child: PageView.builder(itemBuilder: (context,index){
                  return Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Stack(
                            children: [
                              Image.network(
                                  '${imageApiUrl}${picList[index]['pic']}'
                              ),
                              Positioned(
                                top: 5.0,
                                right: 5.0,
                                child: GestureDetector(
                                  onTap: (){
                                    Navigator.of(context).pop();
                                  },
                                  child: Align(
                                    alignment: Alignment.topRight,
                                    child: CircleAvatar(
                                      radius: 14.0,
                                      backgroundColor: Colors.black.withOpacity(0.8),
                                      child: Icon(Icons.close, color: Colors.grey),
                                    ),
                                  ),
                                ),
                              ),
                            ]
                        ),
                      ]
                  );
                },itemCount: picList.length,)
            );
          },
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    String _registrationId = context.watch<AuthProvider>().registrationId;
    int langId = getCurrentLangId(context);
    fetchNewHomeAds(context, langId);
    fetchHomeBanner(context, langId);
    fetchUpdatePop(context,langId);
    return RefreshIndicator(
      onRefresh: ()async{
        try {
          fetchHomeBanner(context, langId);
        } catch (e) {
          print('Failed to download file: $e');
        }
        },
      child: WillPopScope( //Prevent android back action
        onWillPop: () async => false,
        child: Stack(
          children: [
            Container(
              width: double.infinity,
              // height: SizeConfig.screenHeight,
              height: double.infinity,
              // color: kPrimaryColor,
              color: getColorFromHex('#00B2C0').withAlpha(50),
              // decoration: BoxDecoration(
              //
              // ),
            ),
            SingleChildScrollView(
              child: Column(
                children: [
                  HomeBanner(),
                  // SizedBox(height: getPropScreenWidth(5)),
                  HomeMenu(),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

}
