import 'package:benecol_flutter/config/config.dart';
import 'package:benecol_flutter/models/profile.dart';
import 'package:benecol_flutter/providers/user_provider.dart';
import 'package:benecol_flutter/screens/profile/apply_points/apply_points_screen.dart';
import 'package:benecol_flutter/screens/profile/exchange_products/exchange_products_screen.dart';
import 'package:benecol_flutter/screens/profile/point_record/point_record_screen.dart';
import 'package:benecol_flutter/screens/profile/user_message/user_message_screen.dart';
import 'package:benecol_flutter/screens/profile/widgets/profile_small_row.dart';
import 'package:benecol_flutter/screens/profile/profile_edit/profile_edit_screen.dart';
import 'package:benecol_flutter/util/utils.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../providers/auth_provider.dart';
import '../../../services/myFirebase.dart';
import '../../home/home_screen.dart';
import '../../login/login_screen.dart';
import '../point_record/widgets/point_record_clause_modal.dart';

class ProfileBody extends StatelessWidget {
  ProfileBody({ Key? key }) : super(key: key);
  late AppLocalizations T;

  var icon = {
  	"profile":"assets/icons/icon-8.png",
  	"member_points":"assets/icons/ic_jifenjilv.png",
  	"apply_points":"assets/icons/ic_jifendengji.png",
  	"exchange_products":"assets/icons/ic_duihuanlipin.png",
  	"user_message":"assets/icons/ic_huiyuanxinxi.png"
  };

  @override
  Widget build(BuildContext context) {

    T = AppLocalizations.of(context)!;
    return ListView(
      children: [
        buildProfileRow(context),
        // buildPointRecordRow(context), /// 積分記錄
        buildPointApplyRow(context),
        buildExchangeProductsRow(context),
        // buildDivider(),
        buildUserMessageRow(context),

        SizedBox(height: 35,),
        Center(
          child: GestureDetector(
            onTap: (){
              showClauseModal(context);
            },
            child: Container(
              width: 150,
              height: 45,
              alignment: Alignment.center,
              child: Text(T.pointRecordClause,style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                color: Colors.white
              ),),
              decoration: BoxDecoration(
                color: getColorFromHex('#bad001'),
                borderRadius: BorderRadius.all(Radius.circular(10)),
              ),
            ),
          ),
        ),
        SizedBox(
          height: 35,
        ),



        Center(
          child: MaterialButton(onPressed: ()async{
            await context.read<AuthProvider>().logout();
            context.read<UserProvider>().resetUserProfile();
            unSubscribeFirebaseTopicAccordingToUser(context);
            Navigator.pushNamedAndRemoveUntil(context, HomeScreen.routeName, (route) => false);

          },color: kPrimaryColor,
          child: Text(T.drawerLogout,style: Theme.of(context).textTheme.bodyLarge!.copyWith(
            color: Colors.white
          ),),minWidth: 330,height: 45,shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(25))
            ),
          ),
        ),
        SizedBox(height: 15,),
        Center(
          child: MaterialButton(onPressed: ()async{

            bool _isDelete = await  showAlertDialogWithConfirmAndCancel(context,title: T.drawerDelete,
                content: T.areYouSureCurrentAccount,
                cancelActionText: T.dialogCancel,confirmActionText: T.dialogConfirm);
            if(!_isDelete)return;
            String currentLangId = getCurrentLangId(context).toString();
            var result = await context.read<AuthProvider>().accountDelete(currentLangId);
            print('result === ${result}');
            await context.read<AuthProvider>().logout();
            context.read<UserProvider>().resetUserProfile();
            unSubscribeFirebaseTopicAccordingToUser(context);
            Navigator.pushNamedAndRemoveUntil(context, HomeScreen.routeName, (route) => false);


          },color: Colors.red,
            child: Text(T.drawerDelete,style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                color: Colors.white
            ),),minWidth: 150,height: 45,shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(25))
            ),
          ),
        ),
      ],
    );
  }
  void showClauseModal(BuildContext context){
    Navigator.of(context).push(
      new MaterialPageRoute(
        builder: (context) {
          return PointRecordClauseModal();
        },
        fullscreenDialog: true,
      ),
    );
  }


  void unSubscribeFirebaseTopicAccordingToUser(BuildContext context){
    print('[Logout] unSubscribeFirebaseTopicAccordingToUser');
    if(context.read<AuthProvider>().isRegisteredFirebaseTestingTopic){
      // MyFirebaseSingleton _myFirebase = new MyFirebaseSingleton();
      // _myFirebase.unSubscribeTestingTopic();
      context.read<AuthProvider>().setIsRegisteredFirebasetestingTopic(false);
    }
  }



  Padding buildProfileRow(BuildContext context) {
    Profile userProfile = context.watch<UserProvider>().userProfile;
    var _userPoint = context.watch<UserProvider>().userPoint;

    return Padding(
        padding: EdgeInsets.symmetric(vertical: 15),
        child: Container(
          width: double.infinity,
          height: 190,
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border(
              top: BorderSide(
                width: 1,
                color: getColorFromHex("#dedede")
              ),
              bottom: BorderSide(
                width: 1,
                color: getColorFromHex("#dedede")
              ),
            )
          ),
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10),
                child: Image.asset(
                  icon['profile']!,
                  width: 70,
                  height: 70,
                ),
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 3),
                  child: Container(
                    color: Colors.white,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GestureDetector(
                          onTap: (){
                            Navigator.pushNamed(context, ProfileEditScreen.routeName);
                          },
                          child: Container(
                            // color: Colors.red,
                            alignment: Alignment.center,
                            // width: double.infinity,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                 alignment: Alignment.center,
                                 // width:double.infinity - 100,
                                 constraints: BoxConstraints(
                                   // maxWidth: 210,
                                   // minWidth: 60
                                 ),
                                 child:Center(
                                   child: Text(
                                     '${userProfile.firstName} ${userProfile.lastName}',
                                     maxLines: 1,
                                     // overflow: TextOverflow.ellipsis,
                                     style: TextStyle(
                                         fontSize: 25
                                     ),
                                   ),
                                 ),
                               ),
                                SizedBox(width: 5,),
                                Image.asset('assets/icons/ic_edit_profile.png',width: 20,height: 20,)
                              ],
                            )
                          ),
                        ),
                        SizedBox(height: 5,),
                        Container(
                            alignment: Alignment.center,
                            width: double.infinity,
                          child: Text(
                            '${userProfile.phone}',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 14
                            )
                          )
                        ),
                        // SizedBox(height: 5,),
                        // GestureDetector(
                        //   onTap: (){
                        //     Navigator.pushNamed(context,PointRecordScreen.routeName);
                        //   },
                        //   child: Container(
                        //       alignment: Alignment.center,
                        //       width: double.infinity,
                        //       child: Text(
                        //           '${T.totalPoints}${_userPoint['points']??''}',
                        //           style: TextStyle(
                        //               color: Colors.black,
                        //               fontSize: 14
                        //           )
                        //       )
                        //   ),
                        // ),

                        // Row(
                        //   mainAxisAlignment: MainAxisAlignment.center,
                        //   children: [
                        //     Text('110'),
                        //     SizedBox(width: 40,),
                        //     Text('2024-02-16 21:47:27')
                        //   ],
                        // ),
                        // SizedBox(height: 5,),
                        // Row(
                        //   mainAxisAlignment: MainAxisAlignment.center,
                        //   children: [
                        //     Text('0'),
                        //     SizedBox(width: 50,),
                        //     Text('2024-02-16 21:47:27')
                        //   ],
                        // ),
                        SizedBox(height: 5,),
                        //
                        // Text('${T.pointRecordFooterTitle}:${_userPoint!['lastDay']??'暫無'}',style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                        //     color: Colors.black,
                        //     fontSize: 14
                        // ),),
                      ],
                    ),
                  ),
                )
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 5),
                child: MaterialButton(
                  onPressed: (){
                    Navigator.pushNamed(context,PointRecordScreen.routeName);

                  }, color: kPrimaryColor,
                  child: Text(
                    T.pointPointsDetail,
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w400,
                      fontSize: 13
                    )
                  ),
                  minWidth: 150,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(25))
                  ),
                ),
              )
            ],
          ),
        ),
      );
  }

  ProfileSmallRow buildPointRecordRow(BuildContext context) {
    return ProfileSmallRow(
      icon: icon['member_points']!,
      text: T.profileMemberPointsTitle,
      press: (){
        Navigator.pushNamed(context, PointRecordScreen.routeName);
      }
    );
  }

  ProfileSmallRow buildPointApplyRow(BuildContext context) {
    return ProfileSmallRow(
      icon: icon['apply_points']!,
      text: T.profileApplyPointsTitle,
      press: (){
        Navigator.pushNamed(context, ApplyPointsScreen.routeName);
      }
    );
  }

  ProfileSmallRow buildExchangeProductsRow(BuildContext context) {
    return ProfileSmallRow(
      icon: icon['exchange_products']!,
      text: T.profileExchangeProductTitle,
      press: (){
        Navigator.pushNamed(context, ExchangeProductsScreen.routeName);
      }
    );
  }

  ProfileSmallRow buildUserMessageRow(BuildContext context) {
    return ProfileSmallRow(
      icon: icon['user_message']!,
      text: T.profileUserMessageTitle,
      press: (){
        Navigator.pushNamed(context, UserMessageScreen.routeName);
      }
    );
  }

  SizedBox buildDivider() {
    return SizedBox(
        width: double.infinity,
        height:16,
        child: DecoratedBox(
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(
                width:1,
                color: getColorFromHex("#dedede"),
              )
            )
          ),
        ),
      );
  }


}
