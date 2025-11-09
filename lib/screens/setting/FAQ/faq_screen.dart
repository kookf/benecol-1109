import 'package:benecol_flutter/config/config.dart';
import 'package:benecol_flutter/providers/setting_provider.dart';
import 'package:benecol_flutter/screens/setting/FAQ/widgets/faq_body.dart';
import 'package:benecol_flutter/util/utils.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class FAQScreen extends StatelessWidget {
  const FAQScreen({ Key? key }) : super(key: key);

  static String routeName = 'FAQScreen';

  Future<void> fetchFaqs(BuildContext context, int langId) async {
    EasyLoading.show();
    await context.read<SettingProvider>().newfetchFAQ(langId);
    EasyLoading.dismiss();
  }

  @override
  Widget build(BuildContext context) {
    int langId = getCurrentLangId(context);
    fetchFaqs(context, langId);
    AppLocalizations T = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
          onTap: (){
            Navigator.of(context).pop();
          },
          child: Image.asset('assets/icons/ic_new_back.png',width: 30,
            height: 30,scale: 4,),
        ),
        // toolbarHeight: kAppBarHeight,
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          T.faqTitle,
          style: TextStyle(
            color: Colors.black,
            fontSize: kAppBarFontSize
          )
        ),
      ),
      body: FAQBody()      
    );
  }
}