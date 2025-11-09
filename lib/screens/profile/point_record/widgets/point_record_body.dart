
import 'package:benecol_flutter/config/config.dart';
import 'package:benecol_flutter/providers/user_provider.dart';
import 'package:benecol_flutter/screens/profile/point_record/widgets/point_record_clause_modal.dart';
import 'package:benecol_flutter/screens/profile/point_record/widgets/point_record_header.dart';
import 'package:benecol_flutter/screens/profile/point_record/widgets/point_record_list_body.dart';
import 'package:benecol_flutter/screens/profile/point_record/widgets/point_record_list_footer.dart';
import 'package:benecol_flutter/screens/profile/point_record/widgets/point_record_list_header.dart';
import 'package:benecol_flutter/screens/profile/point_record/widgets/point_record_list_modal.dart';
import 'package:benecol_flutter/util/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:provider/provider.dart';

class PointRecordBody extends StatefulWidget {
  PointRecordBody({ Key? key }) : super(key: key);

  @override
  _PointRecordBodyState createState() => _PointRecordBodyState();
}

class _PointRecordBodyState extends State<PointRecordBody> {
  late AppLocalizations T;
  Map<String, dynamic>? _userPoint;
  List<Map<String, dynamic>>? _userPointList;
  var icon = {
  	"title":"assets/icons/icon-9.png"
  };

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero).then((value) async{
      getUserPoint(context);
    });
  }

  void showPointRecordModal(BuildContext context){
    Navigator.of(context).push(
      new MaterialPageRoute(
        builder: (context) {
          return PointRecordListModal();
        },
        fullscreenDialog: true,
      ),
    );
  }

  void showClauseModal(BuildContext context){
    Navigator.of(context).push(
      new MaterialPageRoute(
        builder: (context) {
          return PointRecordClauseModal();
        },
        fullscreenDialog: true,
      ),
    );
  }

  Future<void> getUserPoint(BuildContext context) async {
    int _currentId = getCurrentLangId(context);
    await context.read<UserProvider>().getNewUserPoint(context, _currentId.toString());
  }

  @override
  Widget build(BuildContext context) {
    T = AppLocalizations.of(context)!;
    _userPoint = context.watch<UserProvider>().userPoint;
    _userPointList = context.watch<UserProvider>().userPointList;

    // int timestamp = _userPointList?[0]['endTime']; // 时间戳
    // DateTime dateTime = DateTime.fromMillisecondsSinceEpoch(timestamp * 1000);
    // String formattedDate = "${dateTime.year}-${dateTime.month}-${dateTime.day}";


    // int timestamp2 = _userPointList?[1]['endTime']; // 时间戳
    // DateTime dateTime2 = DateTime.fromMillisecondsSinceEpoch(timestamp2 * 1000);
    // String formattedDate2 = "${dateTime2.year}-${dateTime2.month}-${dateTime2.day}";



    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(
                vertical: 20,
                horizontal: 15
              ),
              child: Column(
                children: [
                  Stack(
                    alignment: Alignment.topCenter,
                    children: [
                      Image.asset('assets/icons/ic_jinbi.png',
                        width: 240,
                      ),
                     Container(
                       margin: EdgeInsets.only(top: 150),
                       child: Stack(
                         children: [
                           Container(
                             alignment: Alignment.bottomCenter,
                             height: 260,
                             width: 380,
                             decoration: BoxDecoration(
                               borderRadius: BorderRadius.all(Radius.circular(20)),
                               color: getColorFromHex('#4da134'),
                             ),
                             padding: EdgeInsets.only(left: 0,bottom:15),
                             child: Text('${T.pointRecordFooterTitle}:${_userPoint!['lastDay']??'暫無'}',style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                               color: Colors.white,fontSize: 20
                             ),),
                           ),
                           Container(
                             margin: EdgeInsets.only(top: 0),
                             height: 200,
                             width: 380,
                             decoration: BoxDecoration(
                               borderRadius: BorderRadius.all(Radius.circular(20)),
                               color: getColorFromHex('#3ca8b7'),
                               boxShadow: [
                                 BoxShadow(
                                   color: Colors.black12,
                                   offset: Offset(0, 3),
                                   blurRadius: 1,
                                   spreadRadius: 1
                                 )
                               ]
                             ),
                             child: Column(
                               children: [
                                 Container(
                                   decoration: BoxDecoration(
                                     borderRadius: BorderRadius.all(Radius.circular(25)),
                                     // color: getColorFromHex(hexColor)
                                   ),
                                   padding: EdgeInsets.only(left: 25,right: 90),
                                   height: 60,
                                   child: Row(
                                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                     children: [
                                       Text(T.pointRecordListPointHeader,style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                                         color: Colors.white,fontSize: 18
                                       ),),
                                       Text(T.pointRecordListDateHeader,style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                                         color: Colors.white,fontSize: 18
                                       ),),
                                     ],
                                   ),
                                 ),
                                 Container(
                                   child: Row(
                                     children: [
                                       _userPointList!.isEmpty?SizedBox():Expanded(child: Container(
                                           color: getColorFromHex('#2c7887'),
                                           height: 70,
                                           alignment: Alignment.center,
                                           child: Text('${_userPointList?[0]['points']??'暂无'}',style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                                             fontSize: 30,color: Colors.white,fontWeight: FontWeight.w700,
                                               shadows: [Shadow(color: Colors.black26,blurRadius: 3,offset: Offset(3, 3))]
                                           ),)),flex: 2,),
                                       _userPointList!.isEmpty?SizedBox():Expanded(child: Container(
                                           color: getColorFromHex('#b0cc00'),
                                           height: 70,
                                           alignment: Alignment.center,
                                           child:Text('${_userPointList?[0]['endTime']}',style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                                               fontSize: 30,color: Colors.white,fontWeight: FontWeight.w700,
                                               shadows: [Shadow(color: Colors.black26,blurRadius: 3,offset: Offset(3, 3))]
                                           ),)),flex: 3,)
                                     ],
                                   ),
                                 ),
                                 _userPointList!.isEmpty?SizedBox(): Container(
                                   child: Row(
                                     children: [
                                       Expanded(child: Container(
                                           color: getColorFromHex('#3799a9'),
                                           height: 70,
                                           alignment: Alignment.center,
                                           child: Text('${_userPointList?[1]['points']??'暂无'}',style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                                               fontSize: 30,color: Colors.white,fontWeight: FontWeight.w700,
                                               shadows: [Shadow(color: Colors.black26,blurRadius: 3,offset: Offset(3, 3))]
                                           ),)),flex: 2,),
                                       Expanded(child: Container(
                                           color: getColorFromHex('#72bf38'),
                                           height: 70,
                                           alignment: Alignment.center,
                                           child:Text('${_userPointList?[1]['endTime']}',style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                                               fontSize: 30,color: Colors.white,fontWeight: FontWeight.w700,
                                               shadows: [Shadow(color: Colors.black26,blurRadius: 3,offset: Offset(3, 3))]
                                           ),)),flex: 3,)
                                     ],
                                   ),
                                 )
                               ],
                             ),
                           ),

                         ],
                       ),
                     )
                    ],
                  )
                  // PointRecordHeader(
                  //   icon: icon,
                  //   userPoint: _userPoint?['points'] ?? 0
                  // ),
                  // Padding(
                  //   padding: EdgeInsets.symmetric(
                  //     horizontal: 15
                  //   ),
                  //   child: Column(
                  //     children: [
                  //       SizedBox(
                  //         height: 45
                  //       ),
                  //       PointRecordListHeader(),
                  //       PointRecordListBody(
                  //         userPointList: _userPointList ?? []
                  //       ),
                  //       PointRecordListFooter(
                  //         lastDay: _userPoint?['lastDay'] ?? ''
                  //       ),
                  //
                  //     ],
                  //   ),
                  // ),


                ],
              ),
            ),
          ),
        ),

        Container(
          height: 190,
          width: double.infinity,
          decoration: BoxDecoration(
            image: DecorationImage(
                image: AssetImage('assets/icons/ic_footer.png',),
                colorFilter: ColorFilter.mode(Colors.white.withOpacity(0.1), BlendMode.dstIn),
                fit: BoxFit.cover)
          ),
          child: Align(
            alignment: Alignment.topCenter,
            child: Container(

              width: double.infinity,
              height: 55,
              margin: EdgeInsets.only(left: 15,right: 15,top: 45),
              decoration: BoxDecoration(
                  color: Colors.transparent
              ),
              child: Row(
                children: [
                  Expanded(
                      child: GestureDetector(
                        onTap: (){
                          showPointRecordModal(context);
                        },
                        child: Container(
                          decoration: BoxDecoration(
                              color: kPrimaryColor,
                              borderRadius: BorderRadius.all(Radius.circular(15))
                          ),
                          child: Center(
                            child: Text(
                              // '積分詳情',
                                T.pointRecordDetail,
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14
                                )
                            ),
                          ),
                        ),
                      )
                  ),
                  // SizedBox(width: 15,),
                  // Expanded(
                  //     child: GestureDetector(
                  //       onTap: (){
                  //         showClauseModal(context);
                  //       },
                  //       child: Container(
                  //         decoration: BoxDecoration(
                  //             borderRadius: BorderRadius.all(Radius.circular(15)),
                  //             color: kSecondaryColor
                  //         ),
                  //         child: Center(
                  //           child: Text(
                  //             // '條款及細則',
                  //               T.pointRecordClause,
                  //               style: TextStyle(
                  //                   color: Colors.white,
                  //                   fontSize: 14
                  //               )
                  //           ),
                  //         ),
                  //       ),
                  //     )
                  // )
                ],
              ),
            ),
          ),
        ),
        // Image.asset('assets/icons/ic_footer.png',),


        // Container(
        //   width: double.infinity,
        //   height: 55,
        //   decoration: BoxDecoration(
        //     color: Colors.grey
        //   ),
        //   child: Row(
        //     children: [
        //       Expanded(
        //         child: GestureDetector(
        //           onTap: (){
        //             showPointRecordModal(context);
        //           },
        //           child: Container(
        //             decoration: BoxDecoration(
        //               color: kPrimaryColor
        //             ),
        //             child: Center(
        //               child: Text(
        //                 // '積分詳情',
        //                 T.pointRecordDetail,
        //                 style: TextStyle(
        //                   color: Colors.white,
        //                   fontSize: 17
        //                 )
        //               ),
        //             ),
        //           ),
        //         )
        //       ),
        //       Expanded(
        //         child: GestureDetector(
        //           onTap: (){
        //             showClauseModal(context);
        //           },
        //           child: Container(
        //             decoration: BoxDecoration(
        //               color: kSecondaryColor
        //             ),
        //             child: Center(
        //               child: Text(
        //                 // '條款及細則',
        //                 T.pointRecordClause,
        //                 style: TextStyle(
        //                   color: Colors.white,
        //                   fontSize: 17
        //                 )
        //               ),
        //             ),
        //           ),
        //         )
        //       )
        //     ],
        //   ),
        // )
      ],
    );
  }
}

