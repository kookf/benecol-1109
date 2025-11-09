import 'package:benecol_flutter/models/banner.dart';
import 'package:benecol_flutter/util/size.dart';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

class Slide extends StatelessWidget {
  const Slide({
    Key? key,
    required this.slideData,
    required this.pageController,
  }) : super(key: key);

  final SingleBanner slideData;
  final PageController pageController;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          // child: Image.network(slideData.imagePath)
          child: CachedNetworkImage(
            fit: BoxFit.fitWidth,
            imageUrl: slideData.imagePath
          )
        ),
        Align(
          alignment: Alignment.bottomLeft,
          child: Padding(
            padding: EdgeInsets.only(
              left: 15,
              right: 15,
              bottom: 30,
            ),
            child: Text(
              slideData.title,
              textAlign: TextAlign.left,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              )
            ),
          ),
        )
      ],
    );
  }
}