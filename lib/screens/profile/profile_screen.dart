import 'package:benecol_flutter/config/config.dart';
import 'package:benecol_flutter/screens/profile/widgets/profile_body.dart';
import 'package:benecol_flutter/util/utils.dart';
import 'package:benecol_flutter/widgets/app_drawer.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:benecol_flutter/providers/user_provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({ Key? key }) : super(key: key);
  static final routeName = 'profile';

  void getUserProfile(BuildContext context){
    context.read<UserProvider>().newprofile(context);
  }
  Future<void> getUserPoint(BuildContext context) async {
    int _currentId = getCurrentLangId(context);
    await context.read<UserProvider>().getNewUserPoint(context, _currentId.toString());
  }



  @override
  Widget build(BuildContext context) {
    AppLocalizations T = AppLocalizations.of(context)!;
    getUserProfile(context);
    getUserPoint(context);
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
        title: Text(
          T.profileTitle,
          style: TextStyle(
            fontSize: kAppBarFontSize,
            color: Colors.black
          )
        ),
        elevation: 0,
        iconTheme: IconThemeData(
          color: kPrimaryColor
        ),
      ),
      backgroundColor: getColorFromHex("#efefef"),
      endDrawer: AppDrawer(),
      body: ProfileBody()
    );
  }
}