import 'package:benecol_flutter/config/config.dart';
import 'package:benecol_flutter/screens/login/forget_password/forget_password_screen.dart';
import 'package:benecol_flutter/screens/login/sign_up/sign_up_screen.dart';
import 'package:benecol_flutter/screens/login/widgets/login_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../util/size.dart';
import '../../../util/utils.dart';

class LoginBody extends StatelessWidget {
  Object? args;
  LoginBody({ 
    Key? key,
    this.args
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    AppLocalizations T = AppLocalizations.of(context)!;
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  padding: EdgeInsets.only(left: 25,right: 0),
                  color: Colors.white,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(T.loginTitle,style: TextStyle(
                        fontSize: 30
                      ),),
                      Container(
                        margin: EdgeInsets.only(right: 25),
                        width: 130,
                        color: Colors.white,
                        child: Image(
                          image: AssetImage("assets/images/login/new_logo.png",),
                          // width: 220,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ],
                  ),
                ),
                LoginForm(
                  args: args
                ),
                Container(
                  padding: EdgeInsets.symmetric(vertical: 15),
                  child: GestureDetector(
                    onTap: (){
                      Navigator.pushNamed(context, ForgetPasswordScreen.routeName);
                    },
                    child: Text(
                      T.loginForgetPassword,
                      style: TextStyle(
                        color: getColorFromHex('#76D1AD'),
                        fontSize: 14,
                        decoration: TextDecoration.underline,
                      )
                    ),
                  )
                )
              ],
            )
          ),
        ),
        

        Container(
          height: 210,
          decoration: BoxDecoration(
            image: DecorationImage(
                image: AssetImage('assets/icons/ic_footer.png'),
            fit: BoxFit.fitWidth)
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Center(
                // child: Text('Don\'t hava an account?'),
                child: Text(T.dontHavaAnAccount,),
              ),
              SizedBox(height: 10,),
              GestureDetector(
                onTap: (){
                  Navigator.pushNamed(context, SignUpScreen.routeName);
                },
                child: Center(
                  child: Text(T.loginSignUp,style: TextStyle(
                      color: getColorFromHex('#30BE76')
                  ),),
                ),
              ),
              GestureDetector(
                onTap: (){
                  Navigator.pushNamed(context, SignUpScreen.routeName);
                },
                child: Container(
                    height: 45,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      // color:  kSecondaryColor
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Text(
                        //   T.loginSignUp,
                        //   textAlign: TextAlign.center,
                        //   style: TextStyle(
                        //     color: Colors.white
                        //   )
                        // ),
                      ],
                    )
                ),
              )
            ],
          ),
        ),


      ],
    );
  }
}