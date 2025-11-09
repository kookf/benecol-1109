import 'package:benecol_flutter/providers/auth_provider.dart';
import 'package:benecol_flutter/providers/locale_provider.dart';
import 'package:benecol_flutter/screens/about/about_screen.dart';
import 'package:benecol_flutter/screens/about_oat/about_oat_screen.dart';
import 'package:benecol_flutter/screens/calculator/calculator_screen.dart';
import 'package:benecol_flutter/screens/health/health_screen.dart';
import 'package:benecol_flutter/screens/instruction/instruction_screen.dart';
import 'package:benecol_flutter/screens/latest/latest_screen.dart';
import 'package:benecol_flutter/screens/login/login_screen.dart';
import 'package:benecol_flutter/screens/profile/profile_screen.dart';
import 'package:benecol_flutter/screens/promotion/promotion_screen.dart';
import 'package:benecol_flutter/screens/reminder/reminder_screen.dart';
import 'package:benecol_flutter/screens/setting/setting_screen.dart';
import 'package:benecol_flutter/screens/store/store_screen.dart';
import 'package:benecol_flutter/util/size.dart';
import 'package:benecol_flutter/util/utils.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../benecol_webview_page.dart';

class HomeMenu extends StatelessWidget {
  const HomeMenu({
    Key? key,
  }) : super(key: key);


  @override
  Widget build(BuildContext context) {
    late AppLocalizations T;

    T = AppLocalizations.of(context)!;


    var lang = context.read<LocaleProvider>().locale?.toString() ?? Localizations.localeOf(context).toString();

    return Container(
        padding: EdgeInsets.only(
          top: 10,
          bottom: 15,
        ),
        margin: EdgeInsets.all(10),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 0),
              child: Row(
                // mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                      child: Container(
                        clipBehavior: Clip.hardEdge,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(15))
                        ),
                        child: AspectRatio(
                          aspectRatio: 2/1.9,
                          child:GestureDetector(
                            onTap: (){
                              Navigator.of(context).push(MaterialPageRoute(builder: (context){
                                return BenecolWebViewPage();
                              }));
                                  // Navigator.pushNamed(context, LatestScreen.routeName);
                            },
                            child: Container(
                              color: getColorFromHex('#b5cc2d'),
                              child: Column(
                                mainAxisAlignment:MainAxisAlignment.center ,
                                children: [
                                  Image.asset(
                                      'assets/images/home/new_menu_btn_02.png',
                                  width: 35,height: 35,
                                  ),
                                  SizedBox(height: 10,),
                                  Text(T.latestPageTitle,style: Theme.of(context).textTheme.titleLarge!.copyWith(
                                    color: Colors.white,fontSize: 14
                                  ),),
                                ],
                              ),
                            ),
                          )
                          // MenuButton(
                          //   press: (){
                          //     Navigator.pushNamed(context, LatestScreen.routeName);
                          //   },
                          //   image: 'assets/images/home/$lang/menu_btn_02.png',
                          // ),
                        ),
                      )
                  ),
                  // 2022/08/14 Desc: Roll back oat button due to oat product failure
                  // Expanded(
                  //   child: AspectRatio(
                  //     aspectRatio: 1,
                  //     child: MenuButton(
                  //       press: (){
                  //         Navigator.pushNamed(context, AboutOatScreen.routeName);
                  //       },
                  //       image: 'assets/images/home/$lang/menu_btn_02_new.png',
                  //     ),
                  //   )
                  // ),
                  SizedBox(width:10),
                  Expanded(
                      child: Container(
                        clipBehavior: Clip.hardEdge,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(15))
                        ),
                        child: AspectRatio(
                          aspectRatio: 2/1.9,
                          child:GestureDetector(
                            onTap: (){
                              Navigator.pushNamed(context, StoreScreen.routeName);
                            },
                            child: Container(
                              color: getColorFromHex('#42917a'),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset('assets/images/home/new_menu_btn_03.png',
                                  width: 40,height: 40,
                                  ),
                                  SizedBox(height: 10,),
                                  Text(T.storePageTitle,style: Theme.of(context).textTheme.titleLarge!.copyWith(
                                      color: Colors.white,fontSize: 14
                                  ),),
                                ],
                              ),
                            ),
                          )
                          // MenuButton(
                          //   press: (){
                          //     Navigator.pushNamed(context, StoreScreen.routeName);
                          //
                          //     // Navigator.pushNamedAndRemoveUntil(context, StoreScreen.routeName,
                          //     //         (route) => false);
                          //   },
                          //   image: 'assets/images/home/$lang/menu_btn_03.png',
                          // ),
                        ),
                      )
                  ),
                  SizedBox(width: 10),
                  Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(15))
                        ),
                        clipBehavior: Clip.hardEdge,
                        child: AspectRatio(
                          aspectRatio: 2/1.9,
                          child:GestureDetector(
                            onTap: (){
                              Navigator.pushNamed(context, HealthScreen.routeName);
                            },
                            child: Container(
                              color: getColorFromHex('#518725'),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset('assets/images/home/new_menu_btn_04.png',
                                    width: 40,height: 40,
                                  ),
                                  SizedBox(height: 10,),
                                  Text(T.healthPageTitle,style: Theme.of(context).textTheme.titleLarge!.copyWith(
                                      color: Colors.white,fontSize: 14
                                  ),textAlign: TextAlign.center,),
                                ],
                              ),
                            ),
                          )
                          // MenuButton(
                          //   press: (){
                          //     Navigator.pushNamed(context, HealthScreen.routeName);
                          //
                          //     // Navigator.pushNamedAndRemoveUntil(context, HealthScreen.routeName, (route) => false);
                          //   },
                          //   image: 'assets/images/home/$lang/menu_btn_04.png',
                          // ),
                        ),
                      )
                  ),
                ],
              ),
            ),

            SizedBox(height: 10),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 0),
              child: Row(
                // mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: Container(
                      clipBehavior: Clip.hardEdge,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(15)),
                      ),
                      child: AspectRatio(
                        aspectRatio: 2/1.16,
                        child: GestureDetector(
                          onTap: (){
                            Navigator.pushNamed(context, InstructionScreen.routeName);
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: getColorFromHex('#49b5c4'),
                              image: DecorationImage(image: AssetImage('assets/images/home/mark.png',

                              ),fit: BoxFit.fitWidth)
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset('assets/images/home/new_menu_btn_05.png',
                                  width: 100,height: 100,
                                ),
                                SizedBox(height: 10,),
                                Text(T.instructionPageTitle,style: Theme.of(context).textTheme.titleLarge!.copyWith(
                                    color: Colors.white,fontSize: 14
                                ),),
                              ],
                            ),
                          ),
                        )
                        // MenuButton(
                        //   press: (){
                        //     Navigator.pushNamed(context, InstructionScreen.routeName);
                        //
                        //     // Navigator.pushNamedAndRemoveUntil(context, InstructionScreen.routeName, (route) => false);
                        //   },
                        //   image: 'assets/images/home/$lang/menu_btn_01.png',
                        // ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 10),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 0),
              child: Column(
                children: [
                  Row(
                    // mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(15))
                          ),
                          clipBehavior: Clip.hardEdge,
                          child: AspectRatio(
                            aspectRatio: 2/1.9,
                            child:GestureDetector(
                              onTap: (){
                                Navigator.pushNamed(context, AboutScreen.routeName);
                              },
                              child: Container(
                                color: getColorFromHex('#2e8190'),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Image.asset('assets/images/home/new_menu_btn_06.png',
                                      width: 50,height: 50,
                                    ),
                                    SizedBox(height: 10,),
                                    Text(T.aboutPageTitle,style: Theme.of(context).textTheme.titleLarge!.copyWith(
                                        color: Colors.white,fontSize: 14,
                                    ),textAlign: TextAlign.center,),
                                  ],
                                ),
                              ),
                            )
                            // MenuButton(
                            //   press: (){
                            //     Navigator.pushNamed(context, AboutScreen.routeName);
                            //
                            //     // Navigator.pushNamedAndRemoveUntil(context, AboutScreen.routeName, (route) => false);
                            //   },
                            //   image: 'assets/images/home/$lang/menu_btn_05.png',
                            // ),
                          ),
                        )
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(15))
                          ),
                          clipBehavior: Clip.hardEdge,
                          child: AspectRatio(
                            aspectRatio: 2/1.9,
                            child:GestureDetector(
                              onTap: ()async{
                                    bool isAuth = await context.read<AuthProvider>().isAuthenticated();

                                    Navigator.pushNamed(
                                      context,
                                      isAuth ? PromotionScreen.routeName : LoginScreen.routeName,

                                      arguments: (isAuth) ? null
                                      : PromotionScreen.routeName
                                    );
                              },
                              child: Container(
                                color: getColorFromHex('#388100'),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Image.asset('assets/images/home/new_menu_btn_07.png',
                                      width: 50,height: 50,
                                    ),
                                    SizedBox(height: 10,),
                                    Text( T.promotionPageTitle,style: Theme.of(context).textTheme.titleLarge!.copyWith(
                                        color: Colors.white,fontSize: 14
                                    ),textAlign: TextAlign.center,),
                                  ],
                                ),
                              ),
                            )
                            // MenuButton(
                            //   press: () async {
                            //     bool isAuth = await context.read<AuthProvider>().isAuthenticated();
                            //
                            //     Navigator.pushNamed(
                            //       context,
                            //       isAuth ? PromotionScreen.routeName : LoginScreen.routeName,
                            //
                            //       arguments: (isAuth) ? null
                            //       : PromotionScreen.routeName
                            //     );
                            //     // Navigator.pushNamedAndRemoveUntil(context, PromotionScreen.routeName, (route) => false);
                            //   },
                            //   image: 'assets/images/home/$lang/menu_btn_06.png',
                            // ),
                          ),
                        )
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Container(
                          decoration:BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(15))
                          ),
                          clipBehavior: Clip.hardEdge,
                          child: AspectRatio(
                            aspectRatio: 2/1.9,
                            child: GestureDetector(
                              onTap: ()async{
                                    Navigator.pushNamed(context, CalculatorScreen.routeName,
                                        arguments: (_) => false);
                              },
                              child: Container(
                                color: getColorFromHex('#b0cd00'),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Image.asset('assets/images/home/new_menu_btn_08.png',
                                      width: 50,height: 50,
                                    ),
                                    SizedBox(height: 10,),
                                    Text(T.calculatorPageTitle1,style: Theme.of(context).textTheme.titleLarge!.copyWith(
                                        color: Colors.white,fontSize: 14
                                    ),),
                                  ],
                                ),
                              ),
                            )
                            // MenuButton(
                            //   press: (){
                            //     Navigator.pushNamed(context, CalculatorScreen.routeName,
                            //         arguments: (_) => false);
                            //   },
                            //   image: 'assets/images/home/$lang/menu_btn_07.png',
                            // ),
                          ),
                        )
                      ),
                      // SizedBox(width: 2),

                    ],
                  ),
                  SizedBox(height: 10),
                  Row(
                    // mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.all(Radius.circular(15))
                            ),
                            clipBehavior: Clip.hardEdge,
                            child: AspectRatio(
                              aspectRatio: 2/1.9,
                              child: GestureDetector(
                                onTap: ()async{
                                      Navigator.pushNamed(context, ReminderScreen.routeName, arguments: (_) => false);
                                },
                                child: Container(
                                  color: getColorFromHex('#b0cd00'),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image.asset('assets/images/home/new_menu_btn_09.png',
                                        width: 50,height: 50,
                                      ),
                                      SizedBox(height: 10,),
                                      Text(T.reminderPageTitle,style: Theme.of(context).textTheme.titleLarge!.copyWith(
                                          color: Colors.white,fontSize: 14
                                      ),textAlign: TextAlign.center,),
                                    ],
                                  ),
                                ),
                              )

                              // MenuButton(
                              //   press: (){
                              //     Navigator.pushNamed(context, ReminderScreen.routeName, arguments: (_) => false);
                              //   },
                              //   image: 'assets/images/home/$lang/menu_btn_08.png',
                              // ),
                            ),
                          )
                      ),
                      SizedBox(width:10),
                      Expanded(
                          child: Container(
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.all(Radius.circular(15))
                            ),
                            clipBehavior: Clip.hardEdge,
                            child:
                            AspectRatio(
                              aspectRatio: 2/1.9,
                              child: GestureDetector(
                                onTap: ()async{
                                      bool isAuth = await context.read<AuthProvider>().isAuthenticated();
                                      Navigator.pushNamed(
                                          context,
                                          isAuth ? ProfileScreen.routeName : LoginScreen.routeName,
                                              arguments: (route) => false);
                                },
                                child: Container(
                                  color: getColorFromHex('#bc2230'),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image.asset('assets/images/home/new_menu_btn_10.png',
                                        width: 50,height: 50,
                                      ),
                                      SizedBox(height: 10,),
                                      Text( T.profileTitle,style: Theme.of(context).textTheme.titleLarge!.copyWith(
                                          color: Colors.white,fontSize: 14
                                      ),),
                                    ],
                                  ),
                                ),
                              )
                              // MenuButton(
                              //   press: () async {
                              //     bool isAuth = await context.read<AuthProvider>().isAuthenticated();
                              //     Navigator.pushNamed(
                              //         context,
                              //         isAuth ? ProfileScreen.routeName : LoginScreen.routeName,
                              //             arguments: (route) => false);
                              //     // Navigator.pushNamedAndRemoveUntil(context, LoginScreen.routeName, (_) => false);
                              //   },
                              //   image: 'assets/images/home/$lang/menu_btn_09.png',
                              // ),
                            ),
                          )
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.all(Radius.circular(15))
                          ),
                          clipBehavior: Clip.hardEdge,
                          child: AspectRatio(
                            aspectRatio: 2/1.9,
                            child: GestureDetector(
                              onTap: ()async{
                                    Navigator.pushNamed(context, SettingScreen.routeName);
                              },
                              child: Container(
                                color: getColorFromHex('#757575'),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Image.asset('assets/images/home/new_menu_btn_11.png',
                                      width: 50,height: 50,
                                    ),
                                    SizedBox(height: 10,),
                                    Text(  T.settingTitle,style: Theme.of(context).textTheme.titleLarge!.copyWith(
                                        color: Colors.white,fontSize: 14
                                    ),),
                                  ],
                                ),
                              ),
                            )
                            // MenuButton(
                            //   press: (){
                            //     Navigator.pushNamed(context, SettingScreen.routeName);
                            //     // Navigator.pushNamedAndRemoveUntil(context, SettingScreen.routeName, (_) => false);
                            //   },
                            //   image: 'assets/images/home/$lang/menu_btn_10.png',
                            // ),
                          ),
                        ),
                      ),
                      // SizedBox(width: 2),

                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
    );
  }
}

class MenuButton extends StatelessWidget {
  const MenuButton({
    Key? key,
    required this.press,
    required this.image,
  }) : super(key: key);

  final VoidCallback press;
  final String image;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: press,
      child: DecoratedBox(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(image),
            fit: BoxFit.fill,
          ),
        ),
      ),
    );
  }
}
