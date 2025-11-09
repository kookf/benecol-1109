import 'package:benecol_flutter/providers/about_oat_provider.dart';
import 'package:benecol_flutter/providers/about_provider.dart';
import 'package:benecol_flutter/providers/auth_provider.dart';
import 'package:benecol_flutter/providers/content_provider.dart';
import 'package:benecol_flutter/providers/exchange_provider.dart';
import 'package:benecol_flutter/providers/health_provider.dart';
import 'package:benecol_flutter/providers/store_provider.dart';
import 'package:benecol_flutter/providers/user_provider.dart';
import 'package:benecol_flutter/providers/home_provider.dart';
import 'package:benecol_flutter/providers/locale_provider.dart';
import 'package:benecol_flutter/providers/setting_provider.dart';
import 'package:benecol_flutter/screens/login/login_screen.dart';
import 'package:benecol_flutter/screens/login/registration_certification/registration_certification_page.dart';
import 'package:benecol_flutter/services/localStorage.dart';
import 'package:benecol_flutter/util/routes.dart';
import 'package:benecol_flutter/screens/splash/splash_screen.dart';
import 'package:benecol_flutter/util/size.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'config/config.dart';
import 'l10n/l10n.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:jpush_flutter/jpush_flutter.dart';
import 'package:get/get.dart';
void main()async {

  WidgetsFlutterBinding.ensureInitialized();
  setCustomErrorPage();
  lockDevicePortrait();
  requestPermission();
  connect();
  runApp(MyApp());
  configLoading();

}

JPush jpush = JPush();
/// 极光注册
connect() async {
  // final fcmToken = await FirebaseMessaging.instance.getToken();
  // print('fcmToken ===========${fcmToken}');

  jpush.applyPushAuthority(
      const NotificationSettingsIOS(sound: true, alert: true, badge: true));

  jpush.setup(
    appKey: "aeb690796b4d59c7d1d67a0e",
    channel: "theChannel",
    production: true,
    debug: true, // 设置是否打印 debug 日志
  );
  jpush.setUnShowAtTheForeground(unShow: false);
  jpush.addEventHandler(
    // 接收通知回调方法。
    onReceiveNotification: (Map<String, dynamic> message) async {
      /// ios 接受到极光推送的方法
      debugPrint("flutter onReceiveNotification: $message");

      jpush.setBadge(1);
      // var json = message['message'];
      // Get.snackbar('${json['msg_type']}', '${json['alert']}');
      // var localNotification = LocalNotification(
      //     id: 234,
      //     title: "本地推送",
      //     buildId: 1,
      //     content: "😁 随便写点内容，时间 ${DateTime.now().toIso8601String()}",
      //     fireTime: DateTime.now(), // 立即发送
      //     subtitle: "副标题 123456",
      //     badge: 1,
      //     extra: {"myInfo": "推送信息balabla"} // 携带数据
      // );
      // jpush.sendLocalNotification(localNotification);
    },
    // 点击通知回调方法。
    onOpenNotification: (Map<String, dynamic> message) async {
      /// ios 点击推送的方法
      jpush.setBadge(0);
      debugPrint("flutter onOpenNotification: $message");

    },
    // 接收自定义消息回调方法。
    onReceiveMessage: (Map<String, dynamic> message) async {
      debugPrint("接收自定义消息回调方法 --- flutter onReceiveMessage: $message");
    },
  );
  jpush.setBadge(0);
  jpush.getRegistrationID().then((value) async {
    debugPrint('getRegistrationID  === $value');
    // await PersistentStorage().setStorage('registerID', value);
    // BotToast.showText(text: 'reg_id ========== ${value}');
    // requestDataWithUpDataResgister(value);
    LocalStorageSingleton _localStorageSingleton = LocalStorageSingleton();
    await _localStorageSingleton.setValue('registerID', value);

  });
  debugPrint('getRegistrationID=== ${await jpush.getRegistrationID()}');
}

void lockDevicePortrait(){
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown]);
}
void configLoading(){
  EasyLoading.instance
    ..displayDuration = const Duration(milliseconds: 2000)
    ..indicatorType = EasyLoadingIndicatorType.ring
    ..loadingStyle = EasyLoadingStyle.custom
    ..indicatorSize = 45.0
    ..radius = 10.0
    ..progressColor = Colors.yellow
    ..backgroundColor = Colors.white
    ..indicatorColor = kPrimaryColor
    ..textColor = Colors.black
    ..userInteractions = false
    ..dismissOnTap = false;
}
void setCustomErrorPage() {

  ErrorWidget.builder = (FlutterErrorDetails flutterErrorDetails) {
    return Container(
      color: Colors.white,
      child: const CupertinoActivityIndicator(),
    );
  };
}
class MyApp extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LocaleProvider()),
        ChangeNotifierProvider(create: (_) => HomeProvider()),
        ChangeNotifierProvider(create: (_) => SettingProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => UserProvider()),
        ChangeNotifierProvider(create: (_) => StoreProvider()),
        ChangeNotifierProvider(create: (_) => ExchangeProvider()),
        ChangeNotifierProvider(create: (_) => ContentProvider()),
        ChangeNotifierProvider(create: (_) => HealthProvider()),
        ChangeNotifierProvider(create: (_) => AboutProvider()),
        ChangeNotifierProvider(create: (_) => AboutOatProvider())
      ],
      child: Consumer<LocaleProvider>(
        builder: (context, provider, snapshot) {
          return GetMaterialApp(
            title: 'Benecol App',
            debugShowCheckedModeBanner: false,
            localizationsDelegates: [
              GlobalMaterialLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              AppLocalizations.delegate,
            ],
            supportedLocales: L10n.all,
            theme: ThemeData(
              appBarTheme: AppBarTheme(
                iconTheme: IconThemeData(
                    color: kPrimaryColor
                ),
              )
              // primaryColor: kPrimaryColor,
              // accentColor: kPrimaryLightColor,
              // primarySwatch: MaterialColor(kPrimaryColor),
              // primaryTextTheme: TextTheme(
              //   headline6: TextStyle(
              //     color: Colors.white
              //   )
              // )
            ),
            // home: RegistrationCertificationPage(),
            home: SplashScreen(),
            routes: routes,
            locale: provider.locale,
            // initialRoute: SplashScreen.routeName,
            // builder: EasyLoading.init(),
            builder: (context, Widget){
              Widget = EasyLoading.init()(context,Widget);
              return MediaQuery(
                data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
                child: Widget,
              );
            },
          );
        }
      ),
    );
  }

}
//申请权限
requestPermission() async {
  //多个权限申请
  Map<Permission, PermissionStatus> statuses = await [
    Permission.camera,
    // Permission.photos,
    // Permission.location,
    Permission.storage,
    // Permission.mediaLibrary,
    Permission.microphone,
    Permission.notification
  ].request();
  debugPrint('权限状态  ==== $statuses');
}