import 'dart:async';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'dart:io' show Platform;
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../config/config.dart';

class BenecolWebViewPage extends StatefulWidget {
  const BenecolWebViewPage({Key? key}) : super(key: key);

  @override
  State<BenecolWebViewPage> createState() => _BenecolWebViewPageState();
}

class _BenecolWebViewPageState extends State<BenecolWebViewPage> {
  double lineProgress = 0.0;

  String jumpUrl = '';
  WebViewController? _controller;

  ///检测退出apps
  Future<bool> _exitApp(BuildContext context) async {
    print('asdfasdfa');

    if (await _controller!.canGoBack()) {
      print("onwill goback");
      _controller!.goBack();
      return Future.value(false);
    } else {
      debugPrint("_exit will not go back");
      Navigator.of(context).pop();
      return Future.value(true);
    }
    // return Future.value(false);
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations T = AppLocalizations.of(context)!;

    return WillPopScope(
      onWillPop: () => _exitApp(context),
      child: Scaffold(
        // appBar: PreferredSize(
        //   preferredSize: Size(Get.width, kToolbarHeight),
        //   child: AppBar(
        //     backgroundColor: Colors.white,
        //     title: Text(widget.title),
        //     leading: IconButton(
        //       onPressed: () async{
        //         Get.back();
        //       },
        //       icon: Image.asset(
        //         'images/leftarr.png',
        //         color: Colors.black87,
        //         width: 15,
        //         height: 15,
        //       ),
        //     ),
        //     bottom: PreferredSize(
        //       child: _progressBar(lineProgress,context),
        //       preferredSize: Size.fromHeight(3.0),
        //     ),
        //   ),
        // ),
        appBar: AppBar(
          // toolbarHeight: kAppBarHeight,
          centerTitle: true,
          backgroundColor: Colors.white,
          leading: GestureDetector(
            onTap: () {
              _exitApp(context);
              // Navigator.of(context).pop();
            },
            child: Image.asset(
              'assets/icons/ic_new_back.png',
              width: 30,
              height: 30,
              scale: 4,
            ),
          ),
          // leading: Image.asset('assets/icons/ic_new_back.png',width: 30,height: 30,scale: 4,),
          elevation: 0,
          title: Text(T.latestPageTitle,
              style: TextStyle(fontSize: kAppBarFontSize, color: Colors.black)),
          iconTheme: IconThemeData(color: kPrimaryColor),
          bottom: PreferredSize(
            child: _progressBar(lineProgress, context),
            preferredSize: Size.fromHeight(3.0),
          ),
        ),
        body: Builder(builder: (BuildContext context) {
          return WebView(
            // initialUrl: 'https://uat.web3-it.net/facebook/posts',
            initialUrl: 'https://new2apps.benecolapps.com/facebook/posts',
            javascriptMode: JavascriptMode.unrestricted,
            // zoomEnabled: false,
            onWebViewCreated: (WebViewController webViewController) {
              _controller = webViewController;
              // _controller.complete(webViewController);
//             webViewController.loadHtmlString(
//               '''
//               <!DOCTYPE html>
// <html>
//
// <head><meta name="viewport" content="width=device-width, initial-scale=1.0"></head>
//
// <body>
// <div id="fb-root"></div>
// <script async defer crossorigin="anonymous" src="https://connect.facebook.net/zh_HK/sdk.js#xfbml=1&version=v19.0&appId=1110034916803226" nonce="dGWy2bxA"></script>
//
// <iframe src="https://www.facebook.com/plugins/post.php?href=https%3A%2F%2Fwww.facebook.com%2FBastillepost%2Fposts%2Fpfbid037u8ZJSoxECrdiRSp4srgBWQt27xvMmL6yQG8mRQvuBn1mv9sJytQC5gFSSB2o1bGl&show_text=true&width=500" width="100%" height="474" style="border:none;overflow:hidden" scrolling="no" frameborder="0" allowfullscreen="true" allow="autoplay; clipboard-write; encrypted-media; picture-in-picture; web-share"></iframe>
// <iframe src="https://www.facebook.com/plugins/post.php?href=https%3A%2F%2Fwww.facebook.com%2FBenecolHongKong%2Fposts%2Fpfbid02HRxNGWjgRk1V1k1N2vNwWREEG5Bg9GNxtVpxyp1JvzpwqbU5pkfatiivkM8R77Ywl&show_text=true&width=500" width="100%" height="816" style="border:none;overflow:hidden" scrolling="no" frameborder="0" allowfullscreen="true" allow="autoplay; clipboard-write; encrypted-media; picture-in-picture; web-share"></iframe>
// <iframe src="https://www.facebook.com/plugins/video.php?height=476&href=https%3A%2F%2Fwww.facebook.com%2FBenecolHongKong%2Fvideos%2F1407386579985254%2F&show_text=false&width=476&t=0" width="100%" height="476" style="border:none;overflow:hidden" scrolling="no" frameborder="0" allowfullscreen="true" allow="autoplay; clipboard-write; encrypted-media; picture-in-picture; web-share" allowFullScreen="true"></iframe>
// <iframe src="https://www.facebook.com/plugins/video.php?height=476&href=https%3A%2F%2Fwww.facebook.com%2Fupcarhkg%2Fvideos%2F413703324495674%2F&show_text=false&width=380&t=0" width="100%" height="476" style="border:none;overflow:hidden" scrolling="no" frameborder="0" allowfullscreen="true" allow="autoplay; clipboard-write; encrypted-media; picture-in-picture; web-share" allowFullScreen="true"></iframe>
// </body>
//
//
// </html>
//               ''',
//             );
            },
            onProgress: (int progress) {
              setState(() {
                lineProgress = progress.toDouble() / 100;
              });
            },
            javascriptChannels: <JavascriptChannel>{
              // _toasterJavascriptChannel(context),
            },
            navigationDelegate: (NavigationRequest request) {
              // if (request.url.startsWith('https://www.youtube.com/')) {
              //   print('blocking navigation to $request}');
              //   return NavigationDecision.prevent;
              // }
              jumpUrl =
                  'https://www.facebook.com/story.php?id=743664414525670&story_fbid=774043064821138';
              print('allowing navigation to $request');
              return NavigationDecision.navigate;
            },
            onPageStarted: (String url) {
              jumpUrl =
                  'https://www.facebook.com/story.php?id=743664414525670&story_fbid=774043064821138';
              // _controller!.goBack();
              print('Page started loading: $url');
            },
            onPageFinished: (String url) async {
              print('Page finished loading: $url');
              // if(Platform.isIOS){
              //   return;
              // }
              if (url.contains('https://m.facebook.com') ||
                  url.contains('https://www.facebook.com')) {
                _controller!.goBack();
                openFacebookApp('https://www.facebook.com/');
                print('jumpUrl === ${jumpUrl}');
              }
            },
            onWebResourceError: (WebResourceError error) {
              print('error ===== ${error.description}');
            },
            gestureNavigationEnabled: true,
          );
        }),
      ),
    );
  }

  _progressBar(double progress, BuildContext context) {
    return LinearProgressIndicator(
      minHeight: 1.5,
      backgroundColor: Colors.white70.withOpacity(0),
      value: progress == 1.0 ? 0 : progress,
      valueColor: AlwaysStoppedAnimation<Color>(kPrimaryColor),
    );
  }

  void openFacebookApp(var url) async {
    // final url = 'fb://'; // 替換為您要打開的具體URL Scheme

    // if (await canLaunch(url)) {
    await launch(url);
    // }
    // else {
    //   throw '無法打開URL: $url';
    // }
  }
}
