import 'package:benecol_flutter/screens/login/login_screen.dart';
import 'package:benecol_flutter/util/size.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../../config/config.dart';
import '../../../providers/home_provider.dart';
import '../../../util/utils.dart';
import '../../home/home_screen.dart';

class SplashBody extends StatefulWidget {
  SplashBody({ Key? key }) : super(key: key);

  @override
  State<SplashBody> createState() => _SplashBodyState();
}

class _SplashBodyState extends State<SplashBody> {

   SizeConfig sizeConfig = SizeConfig();
  /// https://play.google.com/store/apps/details?id=app.benecol.benecolapp 谷歌市场链接
   /// https://apps.apple.com/us/app/id925970802 苹果市场链接
   ///
   ///

   Future fetchSplashPic(BuildContext context, int langId) async {
     // EasyLoading.show();
     context.read<HomeProvider>().newFetchSplash(langId);
     // return urlStr;
     // print('picList ===== ${imageApiUrl}${picList['image']}');
     // EasyLoading.dismiss();
   }

  void initState() {
    super.initState();
    Future.delayed(Duration.zero).then((value) async{
      int langId = getCurrentLangId(context);
      _init(context);
      fetchSplashPic(context, langId);
    });

    Future.delayed(Duration(milliseconds: 7000), () {

      print("延时1秒执行");
      Navigator.pushNamedAndRemoveUntil(context, HomeScreen.routeName, (_) => false);


    });
  }

  Future<void> _init(BuildContext context) async {
    sizeConfig.init(context);
    setState(() {

    });
  }

  @override
  Widget build(BuildContext context) {
    var urlStr = context.watch<HomeProvider>().urlPic['image'];
    print('urlStr ======= ${imageApiUrl}${urlStr}');
    return GestureDetector(
      onTap: (){
        Navigator.pushNamedAndRemoveUntil(context, HomeScreen.routeName, (_) => false);
      },
      child:  Container(
        color: Colors.white,

        child: CachedNetworkImage(
            imageUrl:
            '${imageApiUrl}${urlStr}',
                fit: BoxFit.cover,
          height: double.infinity,
        )
        // Image.network(
        //     'https://new2apps.benecolapps.com/storage/202405/20/load/pic/ae5c6f33335a21ede75fba6883682200.jpg',
        //   height: 300,
        //   width: 300,
        // ),
        // decoration: BoxDecoration(
        //   image: DecorationImage(
        //       image: NetworkImage('https://new2apps.benecolapps.com/storage/202405/20/load/pic/ae5c6f33335a21ede75fba6883682200.jpg'),
        //       fit: BoxFit.cover),


          // image: DecorationImage(
          //   image: MediaQuery.of(context).size.width > 740
          //       ? AssetImage('assets/images/splash/splash_background3_tablet.jpg')
          //       : AssetImage('assets/images/splash/splash_background3.jpg'),
          //   fit: BoxFit.cover,
          // ),
      ),
    );
  }
}