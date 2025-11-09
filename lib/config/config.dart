import 'package:benecol_flutter/util/utils.dart';
import 'package:flutter/material.dart';

/// Api Config
final urls = {
  "DEV" : "http://localhost:8000/api/",
  "SIT" : "http://benecol.hksay.com/api/",
  "UAT" : "http://benecol.hksay.com/api/",
  "PROD" : "http://newapps.benecolapps.com/api/",
  "TEST" : "http://benecolapp.ctrlf.hk/api/",
  "NEW" : "http://18.163.183.100/api/v1/",
  "NEW1" : "https://new2apps.benecolapps.com/api/v1/",
};




final env = 'NEW1';

final apiUrl = urls[env]!;

// final imageApiUrl = 'http://18.163.183.100/storage/';
final imageApiUrl = 'https://new2apps.benecolapps.com/storage/';

/// Lang Config
final lang2Id = {
  "en": 1,
  "zh_Hant": 2
};

final id2Lang = {
  1: "en",
  2: "zh_Hant"
};

int getLangId(String langCode){
  return lang2Id[langCode]!;
}

String getLangCode(int langId){
  return id2Lang[langId]!;
}

/// Color Config 
final kPrimaryColor = getColorFromHex('#019BAC');
final kPrimaryLightColor = getColorFromHex('#F4F4F4F4');
final kSecondaryColor = getColorFromHex('#BAD001');
final kDangerColor = getColorFromHex('#F53D3D');
final kDarkColor = getColorFromHex('#222');
final kGreyColor = getColorFromHex('#dedede');

final kAppBarHeight = 40.0;
final kAppBarFontSize = 16.0;

final kDefaultScreenPad = EdgeInsets.symmetric(
  horizontal: 15,
  vertical: 10
);
