import 'package:benecol_flutter/config/config.dart';
import 'package:benecol_flutter/screens/setting/email/widgets/email_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class EmailScreen extends StatelessWidget {
  const EmailScreen({ Key? key }) : super(key: key);

  static final routeName = 'email';

  @override
  Widget build(BuildContext context) {
    AppLocalizations T = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        // toolbarHeight: kAppBarHeight,
        centerTitle: true,
        backgroundColor: Colors.white,
        leading: GestureDetector(
          onTap: (){
            Navigator.of(context).pop();
          },
          child: Image.asset('assets/icons/ic_new_back.png',width: 30,
            height: 30,scale: 4,),
        ),
        // backgroundColor: kPrimaryColor,
        title: Text(
          T.emailUsTitle,
          style: TextStyle(
            fontSize: kAppBarFontSize,
            color: Colors.black
          )
        ),
        elevation: 0,
      ),
      body: EmailBody(),
    );
  }
}