import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';

class Book{
  static List<Chapter> chapters =[
    Chapter("حَرْفُ الأَلِفِ ا ١", "Data/files/1.pdf", 1, 1, "1_1"," ١",1),
    Chapter("حَرْفُ الْبَاءِ ب ٢", "Data/files/2.pdf", 1, 1, "1_2","٢",2),
    Chapter("حَرْفُ الْتَّاءِ ت ٣", "Data/files/3.pdf", 1, 1, "1_3"," ٣",3),
    Chapter("حَرْفُ الْثَّاءِ ث ٤", "Data/files/4.pdf", 1, 1, "1_4","٤",4),
    Chapter("حَرْفُ الْجِّيْمِ ج ٥", "Data/files/5.pdf", 1, 1, "1_5","٥",5),
    Chapter("حَرْفُ الْحَاءِ ح ٦", "Data/files/6.pdf", 1, 1, "1_1","٦",6),
    Chapter( "حَرْفُ الْخَاءِ خ ٧", "Data/files/7.pdf", 1, 1, "1_2","٧",7), //7
    Chapter("حَرْفُ الْدَّالِ د ٨", "Data/files/8.pdf", 1, 1, "1_3","٨",8),
    Chapter("حَرْفُ الْذَّا لِ ذ ٩", "Data/files/9.pdf", 1, 1, "1_4","٩",9),
    Chapter("حَرْفُ الْرَّاءِ ر ١٠", "Data/files/10.pdf", 1, 1, "1_5","١٠",10),
    Chapter("حَرْفُ الْزَّاءِ ز ١١", "Data/files/11.pdf", 1, 1, "1_1"," ١١",11),
    Chapter("حَرْفُ الْسِّيْنِ س ١٢", "Data/files/12.pdf", 1, 1, "1_2","١٢",12),//12
    Chapter("حَرْفُ الْشِّينِ ش ١٣", "Data/files/13.pdf", 1, 1, "1_3","١٣",13),//13
    Chapter("حَرْفُ الْصَّادِ ص ١٤", "Data/files/14.pdf", 1, 1, "1_4","١٤",14),
    Chapter("حَرْفُ الْضَّادِ ض ١٥", "Data/files/15.pdf", 1, 1, "1_5","١٥",15),
    Chapter("حَرْفُ الْطَّاءِ ط ١٦", "Data/files/16.pdf", 1, 1, "1_1","١٦",16),
    Chapter("حَرْفُ الْظَّاءِ ظ ١٧", "Data/files/17.pdf", 1, 1, "1_2","١٧",17),
    Chapter("حَرْفُ الْعَيْنِ ع ١٨", "Data/files/18.pdf", 1, 1, "1_3","١٨",18),//18
    Chapter("حَرْفُ الْغَيْنِ غ ١٩", "Data/files/19.pdf", 1, 1, "1_4","١٩",19),//19
    Chapter("حَرْفُ الْفَاءِ ف ٢٠", "Data/files/20.pdf", 1, 1, "1_5","٢٠",20),
    Chapter("حَرْفُ الْقَافِ ق ٢١", "Data/files/21.pdf", 1, 1, "1_1","٢١",21),
    Chapter("حَرْفُ الْكَافِ ك ٢٢", "Data/files/22.pdf", 1, 1, "1_2","٢٢",22),
    Chapter("حَرْفُ الْلاَّ مِ ل ٢٣", "Data/files/23.pdf", 1, 1, "1_3","٢٣",23),
    Chapter("حَرْفُ الْمِيْمِ م ٢٤", "Data/files/24.pdf", 1, 1, "1_4","٢٤",24),
    Chapter("حَرْفُ الْنُّوْنِ ن ٢٥", "Data/files/25.pdf", 1, 1, "1_5","٢٥",25),
    Chapter("حَرْفُ الْوَّاوِ و ٢٦", "Data/files/26.pdf", 1, 1, "1_1","٢٦",26),
    Chapter("حَرْفُ الْهَاءِ ه ٢٧", "Data/files/27.pdf", 1, 1, "1_2","٢٧",27),
    Chapter("حَرْفُ الْيَاءِ ي ٢٨", "Data/files/28.pdf", 1, 1, "1_3","٢٨",28),
  ];



  static Future<File> fromAsset(String asset, String filename) async {
    // To open from assets, you can copy them to the app storage folder, and the access them "locally"
    Completer<File> completer = Completer();

    try {
      var dir = await getApplicationDocumentsDirectory();
      File file = File("${dir.path}/$filename");
      var data = await rootBundle.load(asset);
      var bytes = data.buffer.asUint8List();
      await file.writeAsBytes(bytes, flush: true);
      completer.complete(file);
    } catch (e) {
      throw Exception('Error parsing asset file!');
    }

    return completer.future;
  }
}

class Chapter{
  late String path;
  late String title;
  late int pageNumber;
  late int volume;
  late String chapter_id;
  String number;
  int numberEng;
  Chapter(this.title,this.path,this.pageNumber,this.volume,this.chapter_id,this.number,this.numberEng);

}

class SubChapter{
  late String path;
  late String title;
  late int pageNumber;
  late String chapter_id;
  late String subChapter_id;
  SubChapter(this.title,this.path,this.pageNumber,this.chapter_id,this.subChapter_id);
}

class VolumeIntro{
  late String title;
  late String path;
  VolumeIntro(this.title,this.path);
}

class VolumeOne{
  static VolumeIntro intro=VolumeIntro("Mu-ujam (Index for words) Vol. 1", "Data/files/Mu-ujam (Index for words) Vol. 1.pdf");
  static const title="Volume one";
   static List<Chapter> chapters=[
     Chapter("حَرْفُ الأَلِفِ ا ١", "Data/files/1.pdf", 1, 1, "1_1"," ١",1),
     Chapter("حَرْفُ الْبَاءِ ب ٢", "Data/files/2.pdf", 1, 1, "1_2","٢",2),
  ];
}


class VolumeTwo{
  static VolumeIntro intro=VolumeIntro("Mu-ujam (Index for words) Vol. 2", "Data/files/Mu-ujam (Index for words) Vol. 2.pdf");
  static const title="Volume two";
  static List<Chapter> chapters=[
    Chapter("حَرْفُ الْتَّاءِ ت ٣", "Data/files/3.pdf", 1, 1, "1_3"," ٣",3),
    Chapter("حَرْفُ الْثَّاءِ ث ٤", "Data/files/4.pdf", 1, 1, "1_4","٤",4),
    Chapter("حَرْفُ الْجِّيْمِ ج ٥", "Data/files/5.pdf", 1, 1, "1_5","٥",5),
    Chapter("حَرْفُ الْحَاءِ ح ٦", "Data/files/6.pdf", 1, 1, "1_1","٦",6),
    Chapter( "حَرْفُ الْخَاءِ خ ٧", "Data/files/7.pdf", 1, 1, "1_2","٧",7), //7
    Chapter("حَرْفُ الْدَّالِ د ٨", "Data/files/8.pdf", 1, 1, "1_3","٨",8),
    Chapter("حَرْفُ الْذَّا لِ ذ ٩", "Data/files/9.pdf", 1, 1, "1_4","٩",9),
    Chapter("حَرْفُ الْرَّاءِ ر ١٠", "Data/files/10.pdf", 1, 1, "1_5","١٠",10),
  ];
}

class VolumeThree{
  static VolumeIntro intro=VolumeIntro("Mu-ujam (Index for words) Vol. 3", "Data/files/Mu-ujam (Index for words) Vol. 3.pdf");
  static const title="Volume three";
  static List<Chapter> chapters=[
    Chapter("حَرْفُ الْزَّاءِ ز ١١", "Data/files/11.pdf", 1, 1, "1_1"," ١١",11),
    Chapter("حَرْفُ الْسِّيْنِ س ١٢", "Data/files/12.pdf", 1, 1, "1_2","١٢",12),//12
    Chapter("حَرْفُ الْشِّينِ ش ١٣", "Data/files/13.pdf", 1, 1, "1_3","١٣",13),//13
    Chapter("حَرْفُ الْصَّادِ ص ١٤", "Data/files/14.pdf", 1, 1, "1_4","١٤",14),
    Chapter("حَرْفُ الْضَّادِ ض ١٥", "Data/files/15.pdf", 1, 1, "1_5","١٥",15),
    Chapter("حَرْفُ الْطَّاءِ ط ١٦", "Data/files/16.pdf", 1, 1, "1_1","١٦",16),
    Chapter("حَرْفُ الْظَّاءِ ظ ١٧", "Data/files/17.pdf", 1, 1, "1_2","١٧",17),
    Chapter("حَرْفُ الْعَيْنِ ع ١٨", "Data/files/18.pdf", 1, 1, "1_3","١٨",18),//18
    Chapter("حَرْفُ الْغَيْنِ غ ١٩", "Data/files/19.pdf", 1, 1, "1_4","١٩",19),//19
    Chapter("حَرْفُ الْفَاءِ ف ٢٠", "Data/files/20.pdf", 1, 1, "1_5","٢٠",20),
    Chapter("حَرْفُ الْقَافِ ق ٢١", "Data/files/21.pdf", 1, 1, "1_1","٢١",21),
    Chapter("حَرْفُ الْكَافِ ك ٢٢", "Data/files/22.pdf", 1, 1, "1_2","٢٢",22),
    Chapter("حَرْفُ الْلاَّ مِ ل ٢٣", "Data/files/23.pdf", 1, 1, "1_3","٢٣",23),
  ];
}

class VolumeFour{
  static VolumeIntro intro=VolumeIntro("Mu-ujam (Index for words) Vol. 4", "Data/files/Mu-ujam (Index for words) Vol. 4.pdf");
  static const title="Volume Four";
  static List<Chapter> chapters=[
    Chapter("حَرْفُ الْمِيْمِ م ٢٤", "Data/files/24.pdf", 1, 1, "1_4","٢٤",24),
    Chapter("حَرْفُ الْنُّوْنِ ن ٢٥", "Data/files/25.pdf", 1, 1, "1_5","٢٥",25),
    Chapter("حَرْفُ الْوَّاوِ و ٢٦", "Data/files/26.pdf", 1, 1, "1_1","٢٦",26),
    Chapter("حَرْفُ الْهَاءِ ه ٢٧", "Data/files/27.pdf", 1, 1, "1_2","٢٧",27),
    Chapter("حَرْفُ الْيَاءِ ي ٢٨", "Data/files/28.pdf", 1, 1, "1_3","٢٨",28),
  ];
}

class VolumeZero{
  static VolumeIntro intro=VolumeIntro("Index Separator", "Data/files/Index seperater.pdf");
  static const title="Volume Four";

}

class VolumeFive{
  static VolumeIntro intro=VolumeIntro("Table of Contents", "Data/files/intro6.pdf");
  static const title="Volume Four";
}