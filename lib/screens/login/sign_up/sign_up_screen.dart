import 'package:benecol_flutter/config/config.dart';
import 'package:benecol_flutter/screens/login/sign_up/widgets/sign_up_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({ Key? key }) : super(key: key);

  static final routeName = 'signup';

  @override
  Widget build(BuildContext context) {
    AppLocalizations T = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        // toolbarHeight: kAppBarHeight,
        centerTitle: true,
        backgroundColor: Colors.white,
        // backgroundColor: kPrimaryColor,
        title: Text(
          T.signupTitle,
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
      backgroundColor: Colors.white,
      body: SignUpBody()
    );
  }
}