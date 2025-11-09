import 'dart:async';
import 'dart:convert';

import 'package:benecol_flutter/screens/login/registration_certification/registration_success_page.dart';
import 'package:benecol_flutter/screens/setting/email/widgets/buttom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import '../../../config/config.dart';
import '../../../services/apiService.dart';
import '../../../services/localStorage.dart';
import '../../../util/utils.dart';

class RegistrationCertificationPage extends StatefulWidget {
  String? code;
  String? email;
  // String? code;
   RegistrationCertificationPage(
       {this.code,this.email,Key? key}) : super(key: key);

  @override
  State<RegistrationCertificationPage> createState() => _RegistrationCertificationPageState();
}

class _RegistrationCertificationPageState extends State<RegistrationCertificationPage> {


  TextEditingController emailTF = TextEditingController();
  TextEditingController codeTF = TextEditingController();

  Timer? t;
  int seconds = 59;   //倒计时 60秒
  String? text = '';
  String? code;    //验证码

  //倒计时
  _showTimer(BuildContext context) {
    AppLocalizations T = AppLocalizations.of(context)!;

    setState(() {
      if (t != null) {
        return;
      }
      // Timer的第一秒倒计时是有一点延迟的，为了立刻显示效果可以添加下一行
      // text = '${seconds}后重新发送';
      t = Timer.periodic(Duration(milliseconds: 1000), (timer) {


        setState(() {
          seconds--;
          if (seconds > 0 ) {
            text = '${seconds}s';
          }else{
            text = T.sendTheVerificationCode;
            seconds = 59;
            t!.cancel(); //清除定时器
            t = null;
          }
          print(seconds);
        });

      });
    });
  }

  requestDataWithSendCode()async{

    ApiService _api =  ApiService();
    LocalStorageSingleton _localStorageSingleton = LocalStorageSingleton();
    String idToken = await _localStorageSingleton.getValue('id_token') ?? '';
    String currentLangId = getCurrentLangId(context).toString();
    final response;
    try{
      EasyLoading.show();
      var params = {
        'email':emailTF.text
      };
      response = await _api.post(
        currentLangId=='2'?'auth.email_verified_send':'auth.email_verified_send/en',
        headers: {'Authorization':'Bearer ${idToken}'},
        sendObj: params,
      );
      if(response['code']  == 200){

        _showTimer(context);

        EasyLoading.showToast(response['message']);


      }else{
        EasyLoading.showToast(response['message']);
      }
      EasyLoading.dismiss();
    }catch (e){
      EasyLoading.dismiss();
    }
  }

  //重新发送验证码
  sendCode() async {

    // if(emailTF.text.isEmpty){
    //   EasyLoading.showToast('請輸入電郵地址');
    //   return;
    // }
    // if(GetUtils.isEmail(emailTF.text)==false){
    //   EasyLoading.showToast('請輸入正確的電郵地址');
    //   return;
    // }
    requestDataWithSendCode();
  }

  /// 认证
  requestDataWithEmailVerified()async{
    var lange = getCurrentLangId(context).toString();
    ApiService _api =  ApiService();
    LocalStorageSingleton _localStorageSingleton = LocalStorageSingleton();
    String idToken = await _localStorageSingleton.getValue('id_token') ?? '';
    final response;
    try{
      EasyLoading.show();
      var params = {
        'email':emailTF.text,
        'captcha_code':codeTF.text
      };
      response = await _api.post(
        lange=='2'?'auth.email_verified':'auth.email_verified/en',
        headers: {'Authorization':'Bearer ${idToken}'},
        sendObj: params,
      );
      if(response['code']  == 200){

        Navigator.of(context).push(MaterialPageRoute(builder: (context){
          return RegistrationSuccessPage();
        }));

        EasyLoading.showToast(response['message']);

      }else{
        EasyLoading.showToast(response['message']);
      }
      EasyLoading.dismiss();
    }catch (e){
      print(e.toString());
      EasyLoading.dismiss();
    }

  }



  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    print('code = ${widget.code}');
    print('email= ${widget.email}');


    codeTF.text = widget.code??'';
    emailTF.text = widget.email??'';

   Future.delayed(Duration(seconds: 1)).then((value) {
     _showTimer(context);
   });
  }


  @override
  void dispose() {
    t?.cancel();
    t = null;
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    AppLocalizations T = AppLocalizations.of(context)!;

    // print(seconds);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.white,
        // backgroundColor: kPrimaryColor,
        title: Text(
            T.registrationCertification,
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
            // color: Colors.yellowAccent,
            width: double.infinity,
            child: Row(
             children: [
               Expanded(
                 flex: 2,
                 child: Container(
                   margin: EdgeInsets.only(left: 25,right: 15),
                   padding: EdgeInsets.only(left: 10),
                   // height: 45,
                   decoration: BoxDecoration(
                       border: Border.all(
                         width: 0.1,
                       ),
                       borderRadius: BorderRadius.all(Radius.circular(5))
                   ),
                   child: TextField(
                     controller: codeTF,
                     inputFormatters: [
                       FilteringTextInputFormatter.digitsOnly,
                       LengthLimitingTextInputFormatter(6),
                     ],
                     decoration: InputDecoration(
                         hintText: T.code,
                         border: InputBorder.none
                     ),
                   ),
                 ),
               ),
               Expanded(
                 flex: 2,
                 child: GestureDetector(
                   onTap: sendCode,
                   child: Container(
                     padding: EdgeInsets.all(5),
                     alignment: Alignment.center,
                     height: 45,
                     margin: EdgeInsets.only(right: 25),
                     decoration: BoxDecoration(
                         borderRadius: BorderRadius.all(Radius.circular(5)),
                       color: seconds==59?getColorFromHex('#48AA43'):
                           Colors.grey,
                     ),
                     child: Text(
                       seconds == 59?'${T.sendTheVerificationCode}':
                       text!
                     ,style: Theme.of(context).textTheme.labelLarge!.copyWith(
                       color: Colors.white,fontSize: 12
                     ),),
                   ),
                 ),
               ),
             ],
         ),
          ),
          Container(
            margin: EdgeInsets.all(20),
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
                    T.registrationCertification,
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
}
