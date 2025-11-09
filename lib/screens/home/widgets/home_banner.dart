import 'package:benecol_flutter/providers/home_provider.dart';
import 'package:benecol_flutter/screens/home/widgets/carousel.dart';
import 'package:benecol_flutter/util/size.dart';
import 'package:provider/provider.dart';
import 'package:flutter/material.dart';


class HomeBanner extends StatelessWidget {
  const HomeBanner({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          AspectRatio(
            aspectRatio: 1.9,
            child: Stack(
              children: [
                Container(
                  color: Colors.transparent,
                  width: double.infinity,
                  child: Padding(
                    padding: EdgeInsets.only(top: 0),
                    child: Carousel(homeBanners: context.watch<HomeProvider>().homeBanners),
                  ),
                ),
                Container(
                  padding: EdgeInsets.only(top: 0,bottom: 0),
                  margin: EdgeInsets.only(left: 0,top: 0),
                  color: Colors.transparent,
                  // color: Colors.red,
                  child: Image.asset('assets/images/home/newbannerbar1.png'
                    ,fit: BoxFit.contain,width: 200,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}