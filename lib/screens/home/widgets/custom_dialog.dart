import 'dart:io';

import 'package:benecol_flutter/util/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class CustomDialog extends StatefulWidget {


   String? urlString;
   CustomDialog({required this.urlString,Key? key}) : super(key: key);

  @override
  State<CustomDialog> createState() => _CustomDialogState();
}

class _CustomDialogState extends State<CustomDialog> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {

    late AppLocalizations T;

    T = AppLocalizations.of(context)!;


    return WillPopScope(
      onWillPop: ()async => false,
      child: Center(

        child: Material(
          color: Colors.transparent,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: Get.width - 70,
                  height: 250,
                  clipBehavior: Clip.hardEdge,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                    color: Colors.white,
                  ),
                  // clipBehavior: Clip.hardEdge,
                  child: Column(
                    children: [
                      Image.asset('assets/images/home/ic_top_bg.png'),
                      SizedBox(height: 15,),
                      Text(T.latestVersionDetected,style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                        fontSize: 18,fontWeight: FontWeight.w500,

                      ),textAlign: TextAlign.center,),
                      // Container(
                      //   alignment: Alignment.center,
                      //   width: Get.width - 140,
                      //   child: Text('更新當前版本',style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      //     fontSize: 14,color: getColorFromHex('#666666'),
                      //   ),),
                      // ),
                      SizedBox(height: 55,),
                      MaterialButton(onPressed: ()async{
                        var url = widget.urlString!;
                        await _launchUrl(url);

                        if(Platform.isIOS){
                          Get.back();
                        }

                        // Get.back();
                      },color: getColorFromHex('#00B2C0'),elevation: 0,
                        minWidth: Get.width - 140,
                        height: 40,
                        shape: RoundedRectangleBorder( borderRadius: BorderRadius.circular(20.0)),
                        child: Text(T.update,
                          style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                        color: Colors.white,
                      ),), // 圆角的半径,
                      ),

                    ],
                  ),
                ),
                SizedBox(height: 15,),

              ],
            ),
          ),
        ),
      ),
    );
  }
  // 打开网址的方法
  Future<void> _launchUrl(String urlStr) async {
    final Uri url = Uri.parse(urlStr);
    //
    launch(urlStr);

    // if (!await launchUrl(url,mode:LaunchMode.externalApplication)) {
    //   throw Exception('Could not launch $url');
    // }
  }
}
