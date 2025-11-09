import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../../../util/utils.dart';

class RegistrationSuccessPage extends StatefulWidget {
  const RegistrationSuccessPage({Key? key}) : super(key: key);

  @override
  State<RegistrationSuccessPage> createState() => _RegistrationSuccessPageState();
}

class _RegistrationSuccessPageState extends State<RegistrationSuccessPage> {

  @override
  Widget build(BuildContext context) {

    AppLocalizations T = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.white,
        // backgroundColor: kPrimaryColor,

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

          SizedBox(height: 25,),

          Text(T.authenticationSuccessful,style: Theme.of(context).textTheme.headlineMedium,),

          Container(
            margin: EdgeInsets.all(25),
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

                  Navigator.of(context).pop();
                  Navigator.of(context).pop();
                  Navigator.of(context).pop();

                  // Navigator.of(context).push(MaterialPageRoute(builder: (context){
                  //   return RegistrationSuccessPage();
                  // }));
                },
                child: Text(
                    T.back,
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
