import 'package:benecol_flutter/config/config.dart';
import 'package:benecol_flutter/screens/store/widgets/store_body.dart';
import 'package:benecol_flutter/widgets/app_drawer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class StoreScreen extends StatelessWidget {
  StoreScreen({ Key? key }) : super(key: key);
  static final routeName = 'store';
  late AppLocalizations T;

  @override
  Widget build(BuildContext context) {
    T = AppLocalizations.of(context)!;
    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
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
            // '銷售地點',
            T.storePageTitle,
            style: TextStyle(
              fontSize: kAppBarFontSize,
              color: Colors.black
            )
          ),
          elevation: 0,
        ),
        backgroundColor: Colors.white,
        endDrawer: AppDrawer(),
        body: StoreBody()
      ),
    );
  }
}