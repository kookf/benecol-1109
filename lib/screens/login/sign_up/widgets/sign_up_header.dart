
import 'package:benecol_flutter/util/size.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class SignUpHeader extends StatelessWidget {
  const SignUpHeader({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    AppLocalizations T = AppLocalizations.of(context)!;
    return Container(
      // color: Colors.yellowAccent,
      padding: EdgeInsets.only(top: 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(T.signupTitle,style: TextStyle(
            fontSize: 26
          ),),
          SizedBox(height: 5,),
          Text(
            T.signupHeader,
            style: TextStyle(
              letterSpacing: 0,
              color: Colors.black,
              fontWeight: FontWeight.w400,
              fontSize: 14
            )
          ),
        ],
      ),
    );
  }
}