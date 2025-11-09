
import 'dart:convert';

import 'package:benecol_flutter/providers/health_provider.dart';
import 'package:benecol_flutter/screens/health/widgets/health_header.dart';
import 'package:benecol_flutter/screens/health/widgets/health_news_card.dart';
import 'package:benecol_flutter/screens/health/widgets/health_tips_card.dart';
import 'package:benecol_flutter/util/utils.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:provider/provider.dart';
// import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

import '../../../providers/setting_provider.dart';
import '../../../services/apiService.dart';
import '../../../services/localStorage.dart';
import '../../setting/FAQ/widgets/faq_body.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

class HealthBody extends StatefulWidget {
  HealthBody({ Key? key }) : super(key: key);

  @override
  _HealthBodyState createState() => _HealthBodyState();
}

class _HealthBodyState extends State<HealthBody> {
  String _activeTab = 'news';
  List<Map<String, dynamic>> _news = [];
  int? _selectedNews;
  List<Map<String, dynamic>> _tips = [];
  int? _selectedTips;
  List<Map<String, dynamic>> _chols = [];
  int? _selectedChols;
  late AppLocalizations T;

  // YoutubePlayerController? _controller;

  YoutubePlayerController? _controller;



  String openLink = '';
  String _tipContent = '';
  String _cholsContent = '';
  requestDataWithDetail(var id)async{

    LocalStorageSingleton _localStorageSingleton = LocalStorageSingleton();

    String idToken = await _localStorageSingleton.getValue('id_token') ?? '';

    ApiService _api = new ApiService();
    String currentLangId = getCurrentLangId(context).toString();
    final response;

    response = await _api.post(
     currentLangId=='2'?'news.details':'news.details/en',
      headers: {'Authorization':'Bearer ${idToken}'},
      // sendObj: {'id':productId},
      sendObj: {'id':id,},
    );

    // if(_activeTab == 'news'){
    //   openLink = response['data']['body'];
    // }else if(_activeTab == 'tips'){
    //   _tipContent = response['data']['body'];
    // }

    return response['data']['body'];
  }
  
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero).then((value) async{
      var currentLangId = getCurrentLangId(context);
      fetchFaqs(context,currentLangId);
      getNews();
      getTips();
      getChols();
      setVars();
    });
  }

  Future<void> fetchFaqs(BuildContext context, int langId) async {
    EasyLoading.show();
    await context.read<SettingProvider>().newfetchFAQ(langId);
    EasyLoading.dismiss();
  }


  setVars(){
    // AppLocalizations T = AppLocalizations.of(context)!;
    // _controller = YoutubePlayerController(
    //   initialVideoId: 'g8tetaWfdZs',
    //   flags: YoutubePlayerFlags(
    //       autoPlay: false,
    //       mute: true,
    //   ),
    // );
    _controller = YoutubePlayerController(
      initialVideoId: 'g8tetaWfdZs',
      params: YoutubePlayerParams(
          // playlist: ['g8tetaWfdZs', 'g8tetaWfdZs'], // Defining custom playlist
          // startAt: Duration(seconds: 30),
          showControls: true,
          showFullscreenButton: true,
      ),
    );
  }

  onTabClick(String tabName){
    setState(() {
      _activeTab = tabName;
    });
  }

  getNews(){
      int _currentId = getCurrentLangId(context);
      context.read<HealthProvider>().newgetNews(context, _currentId.toString());
  }

  getTips(){
      int _currentId = getCurrentLangId(context);
      context.read<HealthProvider>().newgetTips(context, _currentId.toString());
  }

  getChols(){
      int _currentId = getCurrentLangId(context);
      context.read<HealthProvider>().newgetChols(context, _currentId.toString());
  }

  onNewsClick(index){
    setState(() {
      _selectedNews = index;
    });
  }

  onTipsClick(index){

    setState(() {
      _selectedTips = index;
    });
  }

  onCholsClick(index){
    setState(() {
      _selectedChols = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    T = AppLocalizations.of(context)!;
    _news = context.watch<HealthProvider>().news;
    _tips = context.watch<HealthProvider>().tips;


    _chols = context.watch<HealthProvider>().chols;

    return Column(
      children:[ 
        HealthHeader(
          onTabClick: onTabClick,
          activeTab: _activeTab
        ),
        if(_activeTab == 'news')
        Expanded(
          // child: SingleChildScrollView(
          //   child: Padding(
          //     padding: EdgeInsets.only(
          //       left: 15,
          //       right: 15,
          //       bottom: 15
          //     ),
          //     child: Column(
          //       children: List.generate(
          //         _news.length,
          //         (index) => GestureDetector(
          //           onTap: (){
          //             onNewsClick(index);
          //           },
          //           child: HealthNewsCard(
          //             title: _news[index]['title'],
          //             // content: '打開',
          //             content: T.healthOpenNewsCardTxt,
          //             openLink: _news[index]['open'],
          //             isOpened: _selectedNews == index
          //           ),
          //         )
          //       ),
          //     ),
          //   ),
          // ),
          child: Padding(
            padding: EdgeInsets.only(
              left: 0,
              right: 0,
              bottom: 0,
            ),
            child: FAQBody(),
            // child: ListView.builder(
            //   itemCount: _news.length,
            //   itemBuilder: (BuildContext context, int index){
            //     return GestureDetector(
            //       onTap: ()async{
            //         print('object');
            //         openLink = await requestDataWithDetail(_news[index]['id'].toString());
            //         onNewsClick(index);
            //         print(openLink);
            //       },
            //
            //       child: HealthNewsCard(
            //         title: _news[index]['title'],
            //         // content: '打開',
            //         content: T.healthOpenNewsCardTxt,
            //         openLink: openLink,
            //         isOpened: _selectedNews == index
            //       ),
            //     );
            //   }
            // ),
          )

        ),
        if(_activeTab == 'tips')
        Expanded(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.only(
                left: 15,
                right: 15,
                bottom: 15
              ),
              child: Column(
                children: List.generate(
                  _tips.length, 
                  (index) => GestureDetector(
                    onTap: ()async{
                     _tipContent = await requestDataWithDetail(_tips[index]['content'].toString());
                      onTipsClick(index);

                    },
                    child: HealthTipsCard(
                      title: _tips[index]['title'], 
                      content: _tipContent,
                      isOpened: _selectedTips == index
                    ),
                  )
                ),
              ),
            ),
          ),
        ),
        if(_activeTab == 'chols')
        Expanded(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.only(
                left: 15,
                right: 15,
                bottom: 15
              ),
              child: Column(
                children: [
                  // if(_controller != null)
                  // YoutubePlayer(
                  //   controller: _controller!,
                  //   showVideoProgressIndicator: true,
                  // ),
                  if(_controller != null)
                  YoutubePlayerControllerProvider( // Provides controller to all the widget below it.
                    controller: _controller!,
                    child: YoutubePlayerIFrame(
                      aspectRatio: 16 / 9,
                    ),
                  ),
                  ...List.generate(
                    _chols.length, 
                    (index) => GestureDetector(
                      onTap: ()async{
                        _cholsContent = await requestDataWithDetail(_chols[index]['content'].toString());

                        onCholsClick(index);
                      },
                      child: HealthTipsCard(
                        title: _chols[index]['title'], 
                        content: _cholsContent,
                        isOpened: _selectedChols == index
                      ),
                    )
                  ),
                ],
              ),
            ),
          ),
        ),
      ]
    );
  }
}
