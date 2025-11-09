import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:get/get.dart';
import '../../../../config/config.dart';
import '../../../../services/apiService.dart';
import '../../../../services/localStorage.dart';
import '../../../../util/utils.dart';

class SettingPasswordPage extends StatefulWidget {

  var email;
  SettingPasswordPage({this.email,Key? key}) : super(key: key);

  @override
  State<SettingPasswordPage> createState() => _SettingPasswordPageState();
}

class _SettingPasswordPageState extends State<SettingPasswordPage> {



  Timer? t;
  int seconds = 59;   //倒计时 60秒
  String? text = '';
  String? code;    //验证码

  TextEditingController emailTF = TextEditingController();
  TextEditingController codeTF = TextEditingController();
  TextEditingController passwordTF = TextEditingController();
  TextEditingController confirmationPassTF = TextEditingController();



  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    emailTF.text = widget.email??'';

  }
  @override
  Widget build(BuildContext context) {

    AppLocalizations T = AppLocalizations.of(context)!;
    text = T.getMobilePhoneVerificationCode;
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.white,
        // backgroundColor: kPrimaryColor,
        title: Text(
            T.forgetPasswordTitle,
            style: TextStyle(
                fontSize: kAppBarFontSize,
                color: Colors.black
            )
        ),
        elevation: 0,
        leading: GestureDetector(
          onTap: (){
            Navigator.of(context).pop();
          },
          child: Image.asset('assets/icons/ic_new_back.png',width: 30,
            height: 30,scale: 4,),
        ),
      ),
      body: Column(
        children: [

          SizedBox(height: 15,),
          Container(
            padding: EdgeInsets.only(left: 10),
            margin: EdgeInsets.only(left: 25,right: 25),
            // height: 45,
            decoration: BoxDecoration(
                border: Border.all(
                  width: 0.1,
                ),
                borderRadius: BorderRadius.all(Radius.circular(4))
            ),
            child: TextField(
              controller: emailTF,
              decoration: InputDecoration(
                  hintText: T.emailUsEmailFieldTitle,
                  border: InputBorder.none
              ),
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.done,
            ),
          ),

          SizedBox(height: 15,),
          Container(
            padding: EdgeInsets.only(left: 10),
            margin: EdgeInsets.only(left: 25,right: 25),
            // height: 45,
            decoration: BoxDecoration(
                border: Border.all(
                  width: 0.1,
                ),
                borderRadius: BorderRadius.all(Radius.circular(4))
            ),
            child: TextField(
              controller: codeTF,
              decoration: InputDecoration(
                  hintText: T.code,
                  border: InputBorder.none
              ),
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(6),
              ],
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.done,
            ),
          ),

          SizedBox(height: 15,),
          Container(
            padding: EdgeInsets.only(left: 10),
            margin: EdgeInsets.only(left: 25,right: 25),
            // height: 45,
            decoration: BoxDecoration(
                border: Border.all(
                  width: 0.1,
                ),
                borderRadius: BorderRadius.all(Radius.circular(4))
            ),
            child: TextField(
              obscureText: true,
              controller: passwordTF,
              decoration: InputDecoration(
                  hintText: T.signupPasswordFieldTitle,
                  border: InputBorder.none
              ),
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.done,
            ),
          ),

          SizedBox(height: 15,),
          Container(
            padding: EdgeInsets.only(left: 10),
            margin: EdgeInsets.only(left: 25,right: 25),
            // height: 45,
            decoration: BoxDecoration(
                border: Border.all(
                  width: 0.1,
                ),
                borderRadius: BorderRadius.all(Radius.circular(4))
            ),
            child: TextField(
              obscureText: true,
              controller: confirmationPassTF,
              decoration: InputDecoration(
                  hintText: T.signupConfirmPasswordFieldTitle,
                  border: InputBorder.none
              ),
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.done,
            ),
          ),

          // SizedBox(height: 15,),
          // Container(
          //   // color: Colors.yellowAccent,
          //   width: double.infinity,
          //   child: Row(
          //     children: [
          //       Expanded(
          //         flex: 3,
          //         child: Container(
          //           margin: EdgeInsets.only(left: 25,right: 25),
          //           padding: EdgeInsets.only(left: 10),
          //           // height: 45,
          //           decoration: BoxDecoration(
          //               border: Border.all(
          //                 width: 0.1,
          //               ),
          //               borderRadius: BorderRadius.all(Radius.circular(5))
          //           ),
          //           child: TextField(
          //             controller: codeTF,
          //             inputFormatters: [
          //               FilteringTextInputFormatter.digitsOnly,
          //               LengthLimitingTextInputFormatter(6),
          //             ],
          //             decoration: InputDecoration(
          //                 hintText: T.code,
          //                 border: InputBorder.none
          //             ),
          //           ),
          //         ),
          //       ),
          //       Expanded(
          //         child: GestureDetector(
          //           onTap: sendCode,
          //           child: Container(
          //             alignment: Alignment.center,
          //             height: 40,
          //             margin: EdgeInsets.only(right: 25),
          //             decoration: BoxDecoration(
          //               borderRadius: BorderRadius.all(Radius.circular(5)),
          //               color: seconds==59?getColorFromHex('#48AA43'):
          //               Colors.grey,
          //             ),
          //             child: Text(text!
          //               ,style: Theme.of(context).textTheme.labelLarge!.copyWith(
          //                   color: Colors.white,fontSize: 12
          //               ),),
          //           ),
          //         ),
          //       ),
          //     ],
          //   ),
          // ),
          Container(
            margin: EdgeInsets.all(25),
            // color: getColorFromHex('#48AA43'),
            width: double.infinity,
            padding: EdgeInsets.only(top: 18),
            child: MaterialButton(
                elevation: 0,
                color: getColorFromHex('#48AA43'),
                height: 45,
                shape: const RoundedRectangleBorder(
                    borderRadius:BorderRadius.all(Radius.circular(25))
                ),
                onPressed: () async {
                  requestDataWithEmailVerified();
                },
                child: Text(
                    T.enter,
                    style: TextStyle(
                        fontSize: 17,
                        color: Colors.white
                    )
                )
            ),
          )
        ],
      ),
    );
  }

  /// 重新发送验证码
  sendCode() async {

    // if(emailTF.text.isEmpty){
    //   EasyLoading.showToast('請輸入電郵地址');
    //   return;
    // }
    // if(GetUtils.isEmail(emailTF.text)==false){
    //   EasyLoading.showToast('請輸入正確的電郵地址');
    //   return;
    // }
    // requestDataWithSendCode();
  }


  /// 确认
  requestDataWithEmailVerified()async{
    // AppLocalizations T = AppLocalizations.of(context)!;
    var lange = getCurrentLangId(context).toString();
    ApiService _api =  ApiService();
    LocalStorageSingleton _localStorageSingleton = LocalStorageSingleton();
    String idToken = await _localStorageSingleton.getValue('id_token') ?? '';
    final response;
    try{
      EasyLoading.show();
      var params = {
        'email':emailTF.text,
        'captcha_code':codeTF.text,
        'password_new':passwordTF.text,
        'password_confirmation':confirmationPassTF.text,
      };
      response = await _api.post(
       lange=='2'? 'auth.forget_password_do':'auth.forget_password_do/en',
        headers: {'Authorization':'Bearer ${idToken}'},
        sendObj: params,
      );
      if(response['code']  == 200){

        EasyLoading.showToast(response['message']);
        Navigator.of(context).pop();
        Navigator.of(context).pop();
      }else{
        EasyLoading.showToast(response['message']);
      }
      EasyLoading.dismiss();
    }catch (e){
      print(e.toString());
      EasyLoading.dismiss();
    }

  }


}
