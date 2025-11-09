import 'package:benecol_flutter/config/config.dart';
import 'package:benecol_flutter/providers/user_provider.dart';
import 'package:benecol_flutter/screens/about/about_screen.dart';
import 'package:benecol_flutter/screens/about_oat/about_oat_screen.dart';
import 'package:benecol_flutter/screens/calculator/calculator_screen.dart';
import 'package:benecol_flutter/screens/health/health_screen.dart';
import 'package:benecol_flutter/screens/home/home_screen.dart';
import 'package:benecol_flutter/screens/instruction/instruction_screen.dart';
import 'package:benecol_flutter/screens/latest/latest_screen.dart';
import 'package:benecol_flutter/screens/login/login_screen.dart';
import 'package:benecol_flutter/screens/profile/profile_screen.dart';
import 'package:benecol_flutter/screens/promotion/promotion_screen.dart';
import 'package:benecol_flutter/screens/reminder/reminder_screen.dart';
import 'package:benecol_flutter/screens/setting/setting_screen.dart';
import 'package:benecol_flutter/screens/store/store_screen.dart';
import 'package:benecol_flutter/services/myFirebase.dart';
import 'package:benecol_flutter/util/utils.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:benecol_flutter/providers/auth_provider.dart';
import 'package:provider/provider.dart';

import '../screens/home/benecol_webview_page.dart';

class AppDrawer extends StatefulWidget {
  const AppDrawer({ Key? key }) : super(key: key);

  @override
  _AppDrawerState createState() => _AppDrawerState();
}

class _AppDrawerState extends State<AppDrawer> {
  bool _isAuth = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero).then((value) async{
      // int _currentId = getCurrentLangId(context);
      // await context.read<ContentProvider>().getInstructionDetail(context, _currentId.toString());
      bool isAuth = await context.read<AuthProvider>().isAuthenticated();
      setState(() {
        _isAuth = isAuth;
      });
    });
  }

  void unSubscribeFirebaseTopicAccordingToUser(){
    print('[Logout] unSubscribeFirebaseTopicAccordingToUser');
    if(context.read<AuthProvider>().isRegisteredFirebaseTestingTopic){
      // MyFirebaseSingleton _myFirebase = new MyFirebaseSingleton();
      // _myFirebase.unSubscribeTestingTopic();
      // context.read<AuthProvider>().setIsRegisteredFirebasetestingTopic(false);
    }
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations T = AppLocalizations.of(context)!;
    return Scaffold(

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(T.menu,style: Theme.of(context).textTheme.titleMedium,),
        leading: GestureDetector(
          onTap: (){
            Navigator.of(context).pop();
          },
          child: Image.asset('assets/icons/ic_new_back.png',width: 30,
          height: 30,scale: 4,),
        ),
      ),
      body: Drawer(
        width: double.infinity,
        child: Container(
          color: Colors.white,
          child: ListView(
            children: [
              // DrawerItem(
              //   iconImage: "assets/icons/new_menu_1.png",
              //   text: T.drawerHome,
              //   press: (){
              //     Navigator.pushNamedAndRemoveUntil(context, HomeScreen.routeName, (route) => false);
              //   },
              // ),
              // 2022/08/14 Desc: Roll back oat button due to oat product failure
              // DrawerItem(
              //   iconImage: "assets/icons/about_oat.png",
              //   text: T.drawerAboutOat,
              //   press: (){
              //     Navigator.pushNamedAndRemoveUntil(context, AboutOatScreen.routeName, (route) => false);
              //   },
              // ),
              DrawerItem(
                iconImage: "assets/icons/new_menu_1.png",
                text: T.drawerMembership,
                press: (){
                  Navigator.pushNamed(context, InstructionScreen.routeName, arguments: (route) => false);
                },
              ),
              Container(
                width: double.infinity,
                height: 1,
                color:getColorFromHex('#A8B0D9').withAlpha(50),
              ),
              DrawerItem(
                iconImage: "assets/icons/new_menu_2.png",
                text: T.drawerNews,
                press: (){
                  Navigator.of(context).push(MaterialPageRoute(builder: (context){
                    return BenecolWebViewPage();
                  }));
                  // Navigator.pushNamed(context, LatestScreen.routeName, arguments: (route) => false);
                },
              ),
              Container(
                width: double.infinity,
                height: 1,
                color:getColorFromHex('#A8B0D9').withAlpha(50),
              ),
              DrawerItem(
                iconImage: "assets/icons/new_menu_3.png",
                text: T.drawerStore,
                press: (){
                  Navigator.pushNamed(context, StoreScreen.routeName, arguments: (route) => false);
                },
              ),
              Container(
                width: double.infinity,
                height: 1,
                color:getColorFromHex('#A8B0D9').withAlpha(50),
              ),
              DrawerItem(
                iconImage: "assets/icons/new_menu_4.png",
                text: T.drawerHealth,
                press: (){
                  Navigator.pushNamed(context, HealthScreen.routeName, arguments: (route) => false);
                },
              ),
              Container(
                width: double.infinity,
                height: 1,
                color:getColorFromHex('#A8B0D9').withAlpha(50),
              ),
              DrawerItem(
                iconImage: "assets/icons/new_menu_5.png",
                text: T.drawerAbout,
                press: (){
                  // 撒旦發生的發
                Navigator.pushNamed(context, AboutScreen.routeName);

                // Navigator.pushNamed(context, PromotionScreen.routeName, arguments: (route) => false);
                },
              ),
              Container(
                width: double.infinity,
                height: 1,
                color:getColorFromHex('#A8B0D9').withAlpha(50),
              ),
              DrawerItem(
                iconImage: "assets/icons/new_menu_6.png",
                text: T.drawerPromotion,
                press: (){
                  Navigator.pushNamed(context, PromotionScreen.routeName, arguments: (route) => false);
                },
              ),
              Container(
                width: double.infinity,
                height: 1,
                color:getColorFromHex('#A8B0D9').withAlpha(50),
              ),
              DrawerItem(
                iconImage: "assets/icons/new_menu_7.png",
                text: T.drawerCalculator,
                press: (){
                  Navigator.pushNamed(context, CalculatorScreen.routeName, arguments: (route) => false);
                },
              ),
              Container(
                width: double.infinity,
                height: 1,
                color:getColorFromHex('#A8B0D9').withAlpha(50),
              ),



              // DrawerItem(
              //   iconImage: "assets/icons/new_menu_8.png",
              //   text: T.faceBook,
              //   press: (){
              //     Navigator.of(context).push(MaterialPageRoute(builder: (context){
              //       return BenecolWebViewPage();
              //     }));
              //   },
              // ),
              // Container(
              //   width: double.infinity,
              //   height: 1,
              //   color:getColorFromHex('#A8B0D9').withAlpha(50),
              // ),



              // DrawerItem(
              //   iconImage: "assets/icons/menu_8.png",
              //   text: T.drawerMyAccount,
              //   press: () async {
              //     bool isAuth = await context.read<AuthProvider>().isAuthenticated();
              //     Navigator.pushNamedAndRemoveUntil(
              //       context,
              //       isAuth ? ProfileScreen.routeName : LoginScreen.routeName,
              //       (route) => false
              //     );
              //   }
              // ),
              // DrawerItem(
              //   iconImage: "assets/icons/menu_9.png",
              //   text: T.drawerMore,
              //   press: (){
              //     Navigator.pushNamedAndRemoveUntil(context, SettingScreen.routeName, (route) => false);
              //   },
              // ),


              // if(_isAuth)
              // DrawerItem(
              //   iconImage: "assets/icons/menu_10.png",
              //   text: T.drawerLogout,
              //   press: () async {
              //     await context.read<AuthProvider>().logout();
              //     context.read<UserProvider>().resetUserProfile();
              //     unSubscribeFirebaseTopicAccordingToUser();
              //     Navigator.pushNamedAndRemoveUntil(context, LoginScreen.routeName, (route) => false);
              //   },
              // ),
            ],
          ),
        ),
      ),
    );
  }
}

class DrawerItem extends StatelessWidget {
  const DrawerItem({
    Key? key, 
    required this.iconImage, 
    required this.text, 
    required this.press,
  }) : super(key: key);

  final String iconImage;
  final String text;
  final VoidCallback press;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      // dense: true,
      leading: Image.asset(
        iconImage,width: 35,
        height: 35,
        // AssetImage(iconImage),

        // color: kPrimaryColor,
        // size: 30,
      ),
      title: Text(
        text,
        style: TextStyle(
          // color: kPrimaryColor,
          fontSize: 16,
          fontWeight: FontWeight.w400,
        ),
      ),
      horizontalTitleGap: 10,
      onTap: press,
    );
  }
}