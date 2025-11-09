import 'package:benecol_flutter/config/config.dart';
import 'package:benecol_flutter/providers/setting_provider.dart';
import 'package:benecol_flutter/screens/setting/privacy/widgets/privacy_body.dart';
import 'package:benecol_flutter/util/size.dart';
import 'package:benecol_flutter/util/utils.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({ Key? key }) : super(key: key);

  static final routeName = 'privacy';

  Future<void> fetchFaqs(BuildContext context, int langId) async {
    EasyLoading.show();
    await context.read<SettingProvider>().newfetchPrivacy(langId);
    EasyLoading.dismiss();
  }

  @override
  Widget build(BuildContext context) {
    int langId = getCurrentLangId(context);
    fetchFaqs(context, langId);
    AppLocalizations T = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        // toolbarHeight: kAppBarHeight,
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: GestureDetector(
          onTap: (){
            Navigator.of(context).pop();
          },
          child: Image.asset('assets/icons/ic_new_back.png',width: 30,
            height: 30,scale: 4,),
        ),
        title: Text(
          T.privacyPolicyTitle,
          style: TextStyle(
            fontSize: kAppBarFontSize,
            color: Colors.black
          )
        ),
      ),
      body: PrivacyBody(),
    );
  }
}