
import 'dart:async';

import 'package:benecol_flutter/config/config.dart';
import 'package:benecol_flutter/screens/login/sign_up/widgets/sign_up_form_controller.dart';
import 'package:benecol_flutter/screens/setting/privacy/privacy_screen.dart';
import 'package:benecol_flutter/util/size.dart';
import 'package:benecol_flutter/util/utils.dart';
import 'package:benecol_flutter/widgets/date_time_select_input.dart';
import 'package:benecol_flutter/widgets/my_text_input.dart';
import 'package:benecol_flutter/widgets/option_select_input.dart';
import 'package:benecol_flutter/widgets/sms_verification_input.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:benecol_flutter/providers/auth_provider.dart';
import 'package:provider/provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../services/apiService.dart';
import '../../../../services/localStorage.dart';
import '../../../profile/profile_screen.dart';
import '../../login_screen.dart';
import '../../registration_certification/registration_certification_page.dart';

class SignUpForm extends StatefulWidget {
  SignUpFormController controller;

  SignUpForm({
    Key? key,
    required this.controller
  }) : super(key: key);

  @override
  _SignUpFormState createState() => _SignUpFormState(controller);
}

class _SignUpFormState extends State<SignUpForm> {
  bool submited = false;
  String focusField = '';
  List<String> errors = [];
  late Map<String, String> errorMap;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final phoneFieldController = TextEditingController();
  final phoneCodeFieldController = TextEditingController();
  final passwordFieldController = TextEditingController();
  final emailController = TextEditingController();
  final emailCodeController = TextEditingController();
  bool smsSent = false;
  String captchReturned = '';
  late AppLocalizations T;
  bool agreePrivacy = false;
  bool popNullBirthday = false;

  String email = '';
  String lastName = '';
  String name = '';
  String gender = '';
  String birthdate = '';
  String district = '';
  String income = '';
  String password = '';
  String confirmPassword = '';
  String phone = '';
  String captcha = '';
  bool emailFlag = true;
  bool smsFlag = true;
  bool mailFlag = true;

  void addError(errorType){
    if(errors.contains(errorType)) return;
    setState(() {
      errors.add(errorType);
    });
  }
  void removeError(errorType){
    if(!errors.contains(errorType)) return;
    setState(() {
      errors.remove(errorType);
    });
  }

  void submit() async{

    print('submit clicked');

    // await showAlertDialogWithOnlyConfirm(
    //     context,
    //     content: '已成功註冊，確定後自動登入',
    //     actionText: T.dialogConfirm,
    //
    // );
    // Navigator.pop(context);






    print('email == ${email}');
    print('birthdate == ${birthdate}');
    print('object === ${birthdate}');

    if(birthdate == ''){

      var data =   await showAlertDialogWithConfirmAndCancel(context,
          title: T.hint,
          content: T.notBri,
          cancelActionText: T.goFile,
          confirmActionText: T.cR
      );
      if(data == true){
        birthdate = '0000-0000';
      }
    }

    LocalStorageSingleton _localStorageSingleton = LocalStorageSingleton();

    String _reg_id = await _localStorageSingleton.getValue('registerID') ?? '';

    setState(() {
      submited = true;
    });
    checkPrivacyAgreement();


    if(!_formKey.currentState!.validate() || !agreePrivacy){

    }else{
      _formKey.currentState!.save();
      print('gender === ${gender}');
      final Map<String, dynamic> signup = {
        'email': email,
        'email_code': emailCodeController.text,
        'last_name': lastName,
        'first_name': name,
        'phone': phone,
        'phone_code':phoneCodeFieldController.text,
        // 'age': '',
        'gender': gender=='0'?'f':'m',
        'birthday': birthdate,
        // 'district_id': 12,
        'area_id': district,
        'income': income,
        // 'wages':income,
        'password': password,
        'password_confirmation': confirmPassword,
        'reg_id':_reg_id
        // 'flag_email': !!emailFlag?'1':'0',
        // 'flag_sms': !!smsFlag?'1':'0',
        // 'flag_phone': "1",
        // 'flag_mail': !!mailFlag?'1':'0',
        // 'language': getCurrentLangId(context).toString(),
        // 'invitation_code': ''
      };




      if(!checkBirthdayNull()){
        return;
      }


      String currentLangId = getCurrentLangId(context).toString();
      EasyLoading.show();
      var result = await context.read<AuthProvider>().newregister(signup,currentLangId);
      EasyLoading.dismiss();

      bool isSuccess = result['success'];

      print('object === $result');
      if(isSuccess){
        //Registration success
        // showNoIconMessageDialog(T.popupSignupSuccess);
        // Navigator.pop(context);

        // Navigator.of(context).push(MaterialPageRoute(builder: _{
        //   return RegistrationCertificationPage();
        //
        // }));



        // Navigator.of(context).push(MaterialPageRoute(builder: (_){
        //   return RegistrationCertificationPage(
        //     email: email,
        //      code:result['email_verification_code'],
        //   );
        // }));

        await showAlertDialogWithOnlyConfirm(
            context,
            content: '已成功註冊，確定後自動登入',
            actionText: T.dialogConfirm
        );
        Navigator.pop(context);

        FocusScope.of(context).unfocus();

        LocalStorageSingleton _localStorageSingleton = LocalStorageSingleton();
        await _localStorageSingleton.setValue('id_token', result['token']);
        await _localStorageSingleton.setValue('email', result['email']);
        bool isAuth = await context.read<AuthProvider>().isAuthenticated();
        Navigator.pushNamed(
            context,
            isAuth ? ProfileScreen.routeName : LoginScreen.routeName,
            arguments: (route) => false);

        EasyLoading.showToast(result['message']);
      }else{
        //Registration failure
        // print('Registration failure! $result');
        String errorMessage;
        switch(result['type']){
          case ('EMAIL_TAKEN'):
            errorMessage = T.popupSignupEmailTakenError;
            break;
          case ('PHONE_TAKEN'):
            errorMessage = T.popupSignupPhoneTakenError;
            break;
          case ('PHONE_FORMAT'):
            errorMessage = T.popupSignupPhoneFormatError;
            break;
          default:
            // errorMessage = T.popupSignupError;
            errorMessage = result['message'];
            break;
        }
        showNoIconMessageDialog(errorMessage);
      }
    }
  }

  _SignUpFormState(SignUpFormController _controller) {


    _controller.submit = submit;

  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    // _controller.submit = submit;
    widget.controller.submit = submit;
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

  /// 发送手机验证码
  requestDataWithSendCode()async{

    ApiService _api =  ApiService();
    LocalStorageSingleton _localStorageSingleton = LocalStorageSingleton();
    String idToken = await _localStorageSingleton.getValue('id_token') ?? '';
    String currentLangId = getCurrentLangId(context).toString();
    final response;
    try{
      EasyLoading.show();
      var params = {
        'phone':phoneFieldController.text
      };
      response = await _api.post(
        currentLangId=='2'?'phone.send_code':'phone.send_code/en',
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

  Timer? t;
  int seconds = 59;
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


  Timer? t1;
  int seconds1 = 59;
  String? text1 = '';
  String? code1;    //验证码

  //倒计时
  _showTimer1(BuildContext context) {
    AppLocalizations T = AppLocalizations.of(context)!;

    setState(() {
      if (t1 != null) {
        return;
      }
      // Timer的第一秒倒计时是有一点延迟的，为了立刻显示效果可以添加下一行
      // text = '${seconds}后重新发送';
      t1 = Timer.periodic(Duration(milliseconds: 1000), (timer) {

        setState(() {
          seconds1--;
          if (seconds1 > 0 ) {
            text1 = '${seconds1}s';
          }else{
            text1 = T.sendTheVerificationCode;
            seconds1 = 59;
            t1!.cancel(); //清除定时器
            t1 = null;
          }
          print(seconds1);
        });

      });
    });
  }
  // 发送邮箱验证码
  requestDataWithSendEmailCode()async{

    ApiService _api =  ApiService();
    LocalStorageSingleton _localStorageSingleton = LocalStorageSingleton();
    String idToken = await _localStorageSingleton.getValue('id_token') ?? '';
    String currentLangId = getCurrentLangId(context).toString();
    final response;
    try{
      EasyLoading.show();
      var params = {
        'email':emailController.text
      };
      response = await _api.post(
        currentLangId=='2'?'email.send_code':'email.send_code/en',
        headers: {'Authorization':'Bearer ${idToken}'},
        sendObj: params,
      );
      if(response['code']  == 200){

        _showTimer1(context);

        EasyLoading.showToast(response['message']);


      }else{
        EasyLoading.showToast(response['message']);
      }
      EasyLoading.dismiss();
    }catch (e){
      EasyLoading.dismiss();
    }
  }



  void openPrivacyModal(){
    Navigator.push(
      context,
      MaterialPageRoute(
        // builder: (context) => StoreMapScreen(store: store),
        builder: (context) => PrivacyScreen(),
      ),
    );
  }

  void checkPrivacyAgreement(){
    if(!agreePrivacy){
      addError("PRIVACY_ERROR");
    }else{
      removeError("PRIVACY_ERROR");
    }
  }

  bool checkBirthdayNull(){
    if(birthdate == '' && !popNullBirthday){
      promtBirthdayNullReminder();
      return false;
    }else{
      return true;
    }
  }

  void promtBirthdayNullReminder(){
    showSheet(
      context,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 15
        ),
        child: Text(
          T.signupBirthdateNullReminder,
          style: TextStyle(
            fontSize: 18
          )
        ),
      ),
      onClicked: (){
        setState(() {
          popNullBirthday = true;
        });
        Navigator.pop(context);
      },
      actionText: T.dialogConfirm,
    );
  }

  @override
  void dispose() {
    // Clean up the controller when the widget is disposed.
    phoneFieldController.dispose();
    passwordFieldController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    T = AppLocalizations.of(context)!;
    errorMap = {
      "EMAIL_ERROR": T.signupEmailFieldError,
      "LASTNAME_ERROR": T.signupLastNameFieldError,
      "NAME_ERROR": T.signupNameFieldError,
      "BIRTHDATE_ERROR": T.signupBirthDateFieldError,
      "GENDER_ERROR": T.signupGenderFieldError,
      "DISTRICT_ERROR": T.signupDistrictFieldError,
      "INCOME_ERROR": T.signupIncomeFieldError,
      "PASSWORD_ERROR": T.signupPasswordFieldError,
      "CONFIRM_PASSWORD_ERROR": T.signupConfirmPasswordFieldError,
      "PHONE_ERROR": T.signupPhoneFieldError,
      "SMS_ERROR": T.signupCaptchaFieldError,
      "EMPTY_PHONE_ERROR": T.signupEmptyPhoneFieldError,
      "PRIVACY_ERROR": T.signupPrivacyAgreementError
    };

    return Form(
      key: _formKey,
      child: Column(
        children: [
          buildEmailField(),
          SizedBox(height: 15),

          buildEmailCode(),
          SizedBox(height: 15),
          buildLastNameField(),
          SizedBox(height: 15),
          buildNameField(),
          SizedBox(height: 15),
          buildGenderField(),
          SizedBox(height: 15),
          buildBirthDateField(),
          SizedBox(height: 15),
          buildDistrictField(),
          SizedBox(height: 15),
          buildIncomeField(),
          SizedBox(height: 15),
          buildPasswordField(),
          SizedBox(height: 15),
          buildConfirmPasswordField(),
          SizedBox(height: 15),
          /// 联络电话☎️
          buildPhoneField(),
          SizedBox(height: 15),

          buildSMSField1(),
          // buildSMSField(),
          // SizedBox(height: 15),

          buildFlagColumn(),
          SizedBox(height: 15),
          buildPrivacy(),
          SizedBox(height: 15)
        ],
      ),
    );
  }

  Column buildPrivacy() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: (){
                setState(() {
                  agreePrivacy = !agreePrivacy;
                });
                if(submited){
                  checkPrivacyAgreement();
                }
              },
              child:  !!agreePrivacy ?
              Image.asset('assets/icons/ic_check.png',width: 15,height: 15,):
              Image.asset('assets/icons/ic_nocheck.png',width: 15,height: 15,)
              // Icon(
              //   !!agreePrivacy ? Icons.check_box : Icons.check_box_outline_blank,
              //   color: Colors.white,
              //   size: 18
              // ),
            ),
            SizedBox(width: 5),
            Text(
              T.signupPrivacyAgreementPrefix,
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w400,
              )
            ),
            GestureDetector(
              onTap: openPrivacyModal,
              child: Text(
                T.signupPrivacyAgreementSuffix,
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w400,
                  decoration: TextDecoration.underline,
                )
              ),
            ),
          ],
        ),
        SizedBox(height: 5),
        buildFieldError('PRIVACY_ERROR'),
      ],
    );
  }

  Column buildFlagColumn() {
    Expanded buildFlagSingle(VoidCallback onPress, String label, bool isFlagOn) {
      return Expanded(
        child: GestureDetector(
          onTap: onPress,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              !!isFlagOn ?Image.asset('assets/icons/ic_check.png',
                width: 15,height: 15,):
              Image.asset('assets/icons/ic_nocheck.png',width: 15,height: 15,),
              // Icon(
              //   !!isFlagOn ? Icons.check_box : Icons.check_box_outline_blank,
              //   color: Colors.white,
              //   size: 18
              // ),
              SizedBox(width: 5,),
              Text(
                label,
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w400,
                )
              )
            ],
          ),
        )
      );
    }

    return Column(
      children: [
        Row(
          children:[ 
            Expanded(
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 10),
                child: RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: T.signupFlagColumnHeaderPrefix,
                        style: TextStyle(color: Colors.black)
                      ),
                      WidgetSpan(
                        child: Image.asset('assets/icons/ic_check.png',
                        width: 15,height: 15,),
                        // Icon(
                        //   Icons.check_box,
                        //   size: 16,
                        //   color: Colors.white
                        // ),
                      ),

                      TextSpan(
                        text: T.signupFlagColumnHeaderSuffix,
                        style: TextStyle(color: Colors.black)
                      ),
                    ],
                  ),
                )
              )
            )
          ]
        ),
        Row(
          children: [
            buildFlagSingle(
              (){
                setState(() {
                  emailFlag = !emailFlag;
                });
              },
              T.signupFlagColumnEmailLabel,
              emailFlag
            ),
            buildFlagSingle(
              (){
                setState(() {
                  smsFlag = !smsFlag;
                });
              },
              T.signupFlagColumnSmsLabel,
              smsFlag
            ),
            buildFlagSingle(
              (){
                setState(() {
                  mailFlag = !mailFlag;
                });
              },
              T.signupFlagColumnMailLabel,
              mailFlag
            ),
          ],
        ),
        SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: Container(
                height: 1,
                decoration: BoxDecoration(
                  color: Colors.white
                )
              )
            )
          ],
        )
      ],
    );
  }

  Column buildEmailField() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              flex: 2,
              child: MyTextInput(
                label: T.signupEmailFieldTitle,
                primaryColor: Colors.white,
                showLine: false,
                controller: emailController,
                secondaryColor: Colors.grey,
                type: TextInputType.emailAddress,
                focused: focusField == 'email',
                onFocusCallback: (hasFocus) {
                  if(hasFocus){
                    setState(() {
                      focusField = 'email';
                    });
                  }
                },
                onValidateCallback: (String? value) {
                  if(value == null || value.isEmpty || !emailRegExp.hasMatch(value)){
                    addError("EMAIL_ERROR");
                    return '';
                  }
                  return null;
                },
                onChangeCallback: (String? value){
                  if(!submited) return '';
                  if(value != null && value.isNotEmpty && emailRegExp.hasMatch(value)){
                    removeError("EMAIL_ERROR");
                    return '';
                  }else{
                    addError("EMAIL_ERROR");
                  }
                },
                onSavedCallback: (newValue){
                  // print('[EMAIL] onSavedCallback');
                  email = newValue!;
                },
              ),
            ),
            Expanded(child:
            MaterialButton(
              onPressed: (){

                if(emailController.text.isEmpty){
                  EasyLoading.showToast(T.emailUsEmailFieldError);
                  return;
                }
                if(seconds1 != 59){
                  return;
                }
                /// 測試手機號碼
                /// 62112160
                ///

                requestDataWithSendEmailCode();
              },child: Text(seconds1 == 59?
            '${T.sendTheVerificationCode}':
            text1!),)
            )
          ],
        ),
        buildFieldError('EMAIL_ERROR'),

        Container(
          color: Colors.grey,
          height: 1,
          width: double.infinity,
        )
      ],
    );
  }

  Column buildEmailCode() {
    return Column(
      children: [
        Container(
          color: Colors.white,
          child: Row(
            children: [
              Expanded(
                child: MyTextInput(
                  label: T.emailVerificationCode,
                  showLine: false,
                  primaryColor: Colors.white,
                  secondaryColor: kSecondaryColor,
                  type: TextInputType.number,
                  focused: focusField == 'sms',
                  controller: emailCodeController,
                  onFocusCallback: (hasFocus) {
                    if(hasFocus){
                      setState(() {
                        focusField = 'sms';
                      });
                    }
                  },
                  onValidateCallback: (String? value) {
                    // if(value == null || value.isEmpty || !phoneRegExp.hasMatch(value)){
                    //   addError("SMS_ERROR");
                    //   return '';
                    // }
                    // return null;
                  },
                  onChangeCallback: (String? value){
                    if(!submited) return '';
                    if(value != null && value.isNotEmpty && phoneRegExp.hasMatch(value)){
                      removeError("SMS_ERROR");
                      return '';
                    }else{
                      addError("SMS_ERROR");
                    }
                  },
                  onSavedCallback: (newValue){
                    // print('[PHONE] onSavedCallback');
                    // phone = newValue!;
                  },
                ),
              ),
            ],
          ),
        ),
        Container(
          height: 1,
          width: double.infinity,
          color: Colors.grey,
        ),
        // buildFieldError('SMS_ERROR'),
      ],
    );
  }

  Column buildLastNameField() {
    return Column(
      children: [
        MyTextInput(
          label: T.signupLastNameFieldTitle,
          primaryColor: Colors.white,
          secondaryColor: Colors.grey,
          type: TextInputType.text,
          focused: focusField == 'lastname',
          onFocusCallback: (hasFocus) {
            if(hasFocus){
              setState(() {
                focusField = 'lastname';
              });
            }
          },
          onValidateCallback: (String? value) {
            if(value == null || value.isEmpty){
              addError("LASTNAME_ERROR");
              return '';
            }
            return null;
          },
          onChangeCallback: (String? value){
            if(!submited) return '';
            if(value != null && value.isNotEmpty){
              removeError("LASTNAME_ERROR");
              return '';
            }else{
              addError("LASTNAME_ERROR");
            }
          },
          onSavedCallback: (newValue){
            // print('[LASTNAME] onSavedCallback');
            lastName = newValue!;
          },
        ),
        buildFieldError('LASTNAME_ERROR'),
      ],
    );
  }

  Column buildNameField() {
    return Column(
      children: [
        MyTextInput(
          label: T.signupNameFieldTitle,
          primaryColor: Colors.white,
          secondaryColor: Colors.grey,
          type: TextInputType.text,
          focused: focusField == 'name',
          onFocusCallback: (hasFocus) {
            if(hasFocus){
              setState(() {
                focusField = 'name';
              });
            }
          },
          onValidateCallback: (String? value) {
            if(value == null || value.isEmpty){
              addError("NAME_ERROR");
              return '';
            }
            return null;
          },
          onChangeCallback: (String? value){
            if(!submited) return '';
            if(value != null && value.isNotEmpty){
              removeError("NAME_ERROR");
              return '';
            }else{
              addError("NAME_ERROR");
            }
          },
          onSavedCallback: (newValue){
            // print('[NAME] onSavedCallback');
            name = newValue!;
          },
        ),
        buildFieldError('NAME_ERROR'),
      ],
    );
  }

  Column buildBirthDateField(){
    return Column(
      children: [
        DateTimeSelectInput(
          //--------Required--------
          isRegister: true,
          label: T.signupBirthDateFieldTitle,
          style: TextStyle(
            color: Colors.grey,
            fontSize: 16
          ),
          initialValue: '',
          primaryColor: Colors.black,
          secondaryColor: Colors.grey,
          maxDate: DateTime.now().subtract(Duration(days: 18 * 365 - 10)),
          focused: focusField == 'birthDate',
          placeholder: 'YYYY-MM-DD',
          onChangeCallback: (value){

            // if(!submited) return;
            try{

              print('newValue11111=== ${value}');
              birthdate = value;

              DateTime.parse(value);
              removeError("BIRTHDATE_ERROR");
            }catch(e){
            }
          },

          onSavedCallback: (newValue){

            print('newValue=== ${newValue}');
            // print('[BIRTHDATE] onSavedCallback');
            birthdate = newValue!;
          },
          onValidateCallback: (value){
            // try{
            //   DateTime.parse(value!);
            //   return null;
            // }catch(e){
            //   addError("BIRTHDATE_ERROR");
            //   return '';
            // }

            return null;
          },
          onFocusCallback: (hasFocus) {
            if(hasFocus){
              setState(() {
                focusField = 'birthDate';
              });
            }
          },
        ),
        buildFieldError('BIRTHDATE_ERROR'),
      ],
    );
  }

  Column buildGenderField(){
    List<Map<String, String>> genderOptions = [
      {
        'value': '',
        'text': '--'
      },
      {
        'value': '1',
        'text': T.signupGenderMale
      },
      {
        'value': '0',
        'text': T.signupGenderFemale
      }
    ];
    return Column(
      children: [
        OptionSelectInput(
          //--------Required--------
          label: T.signupGenderFieldTitle,
          style: TextStyle(
            color: Colors.grey,
            fontSize: 16
          ),
          initialValue: '',
          options: genderOptions,
          primaryColor: Colors.black,
          secondaryColor: kSecondaryColor,
          focused: focusField == 'gender',
          placeholder: T.signupGenderFieldPlaceholder,
          onChangeCallback: (value){
            if(!submited) return;
            if(value != null && value.isNotEmpty) removeError("GENDER_ERROR");
          },
          onSavedCallback: (newValue){
            print('[GENDER] onSavedCallback');
            if(newValue == "0"){
              gender = '0';
            }else{
              gender = '1';
            }

            print('newValue == ${newValue}');
            // gender = newValue!;
          },
          onValidateCallback: (value){
            print('[GENDER] onValidateCallback');
            if(value == "0"){
              gender = '0';
            }else{
              gender = '1';
            }
            print('gender == ${gender}');

            // if(value == null || value.isEmpty) {
            //   addError("GENDER_ERROR");
            //   return '';
            // }
            return null;
          },
          onFocusCallback: (hasFocus) {
            if(hasFocus){
              setState(() {
                focusField = 'gender';
              });
            }
          },
        ),
        buildFieldError('GENDER_ERROR'),
      ],
    );
  }

  Column buildDistrictField(){
    List<Map<String, String>> districtOptions = [
      {
        'value': '1',
        'text': T.signupDistrictHk
      },
      {
        'value': '2',
        'text': T.signupDistrictKl
      },
      {
        'value': '3',
        'text': T.signupDistrictNt
      }
    ];
    return Column(
      children: [
        OptionSelectInput(
          //--------Required--------
          label: T.signupDistrictFieldTitle,
          style: TextStyle(
            color: Colors.grey,
            fontSize: 16
          ),
          initialValue: '',
          point: '',
          options: districtOptions,
          primaryColor: Colors.black,
          secondaryColor: Colors.black,
          focused: focusField == 'district',
          placeholder: T.signupDistrictFieldPlaceholder,
          placeholderColor: Colors.black,
          onChangeCallback: (value){
            if(!submited) return;
            if(value != null && value.isNotEmpty) removeError("DISTRICT_ERROR");
          },
          onSavedCallback: (newValue){
            // print('[DISTRICT] onSavedCallback');
            district = newValue!;
          },
          onValidateCallback: (value){
            if(value == null || value.isEmpty) {
              addError("DISTRICT_ERROR");
              return '';  
            }
          },
          onFocusCallback: (hasFocus) {
            if(hasFocus){
              setState(() {
                focusField = 'district';
              });
            }
          },
        ),
        buildFieldError('DISTRICT_ERROR'),
      ],
    );
  }

  Column buildIncomeField(){
    List<Map<String, String>> incomeOptions = [
      {
        'value': '',
        'text': '--'
      },
      {
        'value': 'below_9999',
        'text': 'HK\$0-\$9,999'
      },
      {
        'value': '10000_19000',
        'text': 'HK\$10,000-\$19,999'
      },
      {
        'value': '20000_29000',
        'text': 'HK\$20,000-\$29,999'
      },
      {
        'value': 'above_30000',
        'text': '> HK\$30,000'
      }
    ];
    return Column(
      children: [
        OptionSelectInput(
          //--------Required--------
          label: T.signupIncomeFieldTitle,
          style: TextStyle(
            color: Colors.grey,
            fontSize: 16
          ),
          initialValue: '', point: '',
          options: incomeOptions,
          primaryColor: Colors.black,
          secondaryColor: Colors.black,
          focused: focusField == 'income',
          placeholder: T.signupIncomeFieldPlaceholder,
          placeholderColor: Colors.black,
          onChangeCallback: (value){
            if(!submited) return;
            // if(value != null && value.isNotEmpty) removeError("INCOME_ERROR");
          },
          onSavedCallback: (newValue){
            if(newValue==null){
              income = '';
            }else{
              income = newValue;
            }
          },
          onValidateCallback: (value){
            // if(value == null || value.isEmpty) addError("INCOME_ERROR");
            return null;
          },
          onFocusCallback: (hasFocus) {
            if(hasFocus){
              setState(() {
                focusField = 'income';
              });
            }
          },
        ),
        buildFieldError('INCOME_ERROR'),
      ],
    );
  }

  Column buildPasswordField() {
    return Column(
      children: [
        MyTextInput(
          label: T.signupPasswordFieldTitle,
          primaryColor: Colors.white,
          secondaryColor: kSecondaryColor,
          type: TextInputType.text,
          focused: focusField == 'password',
          controller: passwordFieldController,
          obscureText: true,
          autocorrect: false,
          enableSuggestions: false,
          onFocusCallback: (hasFocus) {
            if(hasFocus){
              setState(() {
                focusField = 'password';
              });
            }
          },
          onValidateCallback: (String? value) {
            if(value == null || value.isEmpty || value.length < 8){
              addError("PASSWORD_ERROR");
              return '';
            }
            return null;
          },
          onChangeCallback: (String? value){
            if(!submited) return '';
            if(value != null && value.isNotEmpty && value.length >= 8){
              removeError("PASSWORD_ERROR");
              return '';
            }else{
              addError("PASSWORD_ERROR");
            }
          },
          onSavedCallback: (newValue){
            // print('[PASSWORD] onSavedCallback');
            password = newValue!;
          },
        ),
        buildFieldError('PASSWORD_ERROR'),
      ],
    );
  }

  Column buildConfirmPasswordField() {
    return Column(
      children: [
        MyTextInput(
          label: T.signupConfirmPasswordFieldTitle,
          primaryColor: Colors.white,
          secondaryColor: kSecondaryColor,
          type: TextInputType.text,
          focused: focusField == 'confirmPassword',
          obscureText: true,
          autocorrect: false,
          enableSuggestions: false,
          onFocusCallback: (hasFocus) {
            if(hasFocus){
              setState(() {
                focusField = 'confirmPassword';
              });
            }
          },
          onValidateCallback: (String? value) {
            if(passwordFieldController.text != value){
              addError("CONFIRM_PASSWORD_ERROR");
              return '';
            }
          },
          onChangeCallback: (String? value){
            if(!submited) return '';
            if(passwordFieldController.text == value){
              removeError("CONFIRM_PASSWORD_ERROR");
              return '';
            }else{
              addError("CONFIRM_PASSWORD_ERROR");
            }
          },
          onSavedCallback: (newValue){
            confirmPassword = newValue!;
          },
        ),
        buildFieldError('CONFIRM_PASSWORD_ERROR'),
      ],
    );
  }

  Column buildPhoneField() {
    return Column(
      children: [
        Container(
          color: Colors.white,
          child: Row(
            children: [
              Expanded(
                flex: 2,
                child: MyTextInput(
                  label: T.signupPhoneFieldTitle,
                  showLine: false,
                  primaryColor: Colors.white,
                  secondaryColor: kSecondaryColor,
                  type: TextInputType.number,
                  focused: focusField == 'phone',
                  controller: phoneFieldController,
                  onFocusCallback: (hasFocus) {
                    if(hasFocus){
                      setState(() {
                        focusField = 'phone';
                      });
                    }
                  },
                  onValidateCallback: (String? value) {
                    if(value == null || value.isEmpty || !phoneRegExp.hasMatch(value)){
                      addError("PHONE_ERROR");
                      return '';
                    }
                    return null;
                  },
                  onChangeCallback: (String? value){
                    if(!submited) return '';
                    if(value != null && value.isNotEmpty && phoneRegExp.hasMatch(value)){
                      removeError("PHONE_ERROR");
                      return '';
                    }else{
                      addError("PHONE_ERROR");
                    }
                  },
                  onSavedCallback: (newValue){
                    // print('[PHONE] onSavedCallback');
                    phone = newValue!;
                  },
                ),
              ),
              Expanded(
                  flex: 1,child:
              MaterialButton(
                onPressed: (){
                  if(phoneFieldController.text.isEmpty){
                    EasyLoading.showToast(T.pleaseEnterPhoneNumber);
                    return;
                  }
                  if(seconds != 59){
                    return;
                  }
                  /// 測試手機號碼
                  /// 62112160
                  ///

                  requestDataWithSendCode();
                },child: Text(seconds == 59?'${T.sendTheVerificationCode}':
              text!),)
              )
            ],
          ),
        ),
        Container(
          height: 1,
          width: double.infinity,
          color: Colors.grey,
        ),
        buildFieldError('PHONE_ERROR'),
      ],
    );
  }

  Column buildSMSField1() {
    return Column(
      children: [
        Container(
          color: Colors.white,
          child: Row(
            children: [
              Expanded(
                child: MyTextInput(
                  label: T.signupCaptchaFieldTitle,
                  showLine: false,
                  primaryColor: Colors.white,
                  secondaryColor: kSecondaryColor,
                  type: TextInputType.number,
                  focused: focusField == 'sms',
                  controller: phoneCodeFieldController,
                  onFocusCallback: (hasFocus) {
                    if(hasFocus){
                      setState(() {
                        focusField = 'sms';
                      });
                    }
                  },
                  onValidateCallback: (String? value) {
                    // if(value == null || value.isEmpty || !phoneRegExp.hasMatch(value)){
                    //   addError("SMS_ERROR");
                    //   return '';
                    // }
                    // return null;
                  },
                  onChangeCallback: (String? value){
                    if(!submited) return '';
                    if(value != null && value.isNotEmpty && phoneRegExp.hasMatch(value)){
                      removeError("SMS_ERROR");
                      return '';
                    }else{
                      addError("SMS_ERROR");
                    }
                  },
                  onSavedCallback: (newValue){
                    // print('[PHONE] onSavedCallback');
                    // phone = newValue!;
                  },
                ),
              ),
            ],
          ),
        ),
        Container(
          height: 1,
          width: double.infinity,
          color: Colors.grey,
        ),
        // buildFieldError('SMS_ERROR'),
      ],
    );
  }


  // Column buildSMSField() {
  //   return Column(
  //     children: [
  //       SMSVerificationInput(
  //         //--------Required--------
  //         label: T.signupCaptchaFieldTitle,
  //         style: TextStyle(
  //           color: kSecondaryColor,
  //           fontSize: 16
  //         ),
  //         initialValue: '',
  //         options: [],
  //         primaryColor: Colors.white,
  //         secondaryColor: kSecondaryColor,
  //         focused: focusField == 'sms',
  //         getPhoneValue: (){
  //           //get phone input field value and return
  //           // print('This is the phoneFieldValue: ${phoneFieldController.text}');
  //           return phoneFieldController.text;
  //         },
  //         onChangeCallback: (value){
  //           if(!smsSent) return;
  //           if(captchReturned != value){
  //             addError('SMS_ERROR');
  //           }else{
  //             removeError('SMS_ERROR');
  //           }
  //         },
  //         onSavedCallback: (value){
  //
  //         },
  //         onValidateCallback: (value){
  //           if(!smsSent || smsSent && captchReturned != value){
  //             addError('SMS_ERROR');
  //             return '';
  //           }
  //           return null;
  //         },
  //         onFocusCallback: (hasFocus) {
  //           if(hasFocus){
  //             setState(() {
  //               focusField = 'sms';
  //             });
  //           }
  //         },
  //         onClickSendSMSCallback: (result){
  //           // print('onClickEndSMSCallback: $result');
  //           if(result['success'] == true && result['captcha'].toString().isNotEmpty){
  //             removeError('SMS_ERROR');
  //             removeError('EMPTY_PHONE_ERROR');
  //             setState(() {
  //               smsSent = true;
  //               captchReturned = result['captcha'].toString();
  //             });
  //           }
  //           if(result['success'] == false){
  //             switch(result['error']){
  //               case ('EMPTY_PHONE_ERROR'):
  //                 addError('EMPTY_PHONE_ERROR');
  //                 removeError('SMS_ERROR');
  //                 setState(() {
  //                   smsSent = false;
  //                 });
  //                 break;
  //               case ('GET_CAPTCHA_API_ERROR'):
  //               case ('INVALID_PHONE_ERROR'):
  //                 addError('SMS_ERROR');
  //                 removeError('EMPTY_PHONE_ERROR');
  //                 setState(() {
  //                   smsSent = false;
  //                 });
  //                 break;
  //             }
  //           }
  //         }
  //       ),
  //       if(smsSent)
  //       Row(
  //         children: [
  //           Expanded(
  //             child: Text(
  //               T.signupSmsSentText,
  //               textAlign: TextAlign.right,
  //               style: TextStyle(
  //                 color: Colors.white,
  //                 fontSize: 14
  //               )
  //             ),
  //           ),
  //         ],
  //       ),
  //       buildFieldError('EMPTY_PHONE_ERROR'),
  //       buildFieldError('SMS_ERROR'),
  //     ],
  //   );
  // }

  Row buildFieldError(errorType) {
    return Row(
      children: [
        if(errors.contains(errorType))
        Expanded(
          child: Text(
            errorMap[errorType]!,
            textAlign: TextAlign.left,
            style: TextStyle(
              color: Colors.red,
              fontSize: 14
            )
          ),
        ),
      ],
    );
  }
}