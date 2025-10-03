import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:quranverseindex3/main.dart';
import 'package:quranverseindex3/presentation/home_page.dart';

import 'package:quranverseindex3/utils/text_theme_extensions.dart';

class SplashScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _SplashScreen();
  }
}

class _SplashScreen extends State<SplashScreen> {
  int splashtime = 5;
  // duration of splash screen on second

  @override
  void initState() {
    Future.delayed(Duration(seconds: splashtime), () async {
      Navigator.pushReplacement(context, MaterialPageRoute(
        //pushReplacement = replacing the route so that
        //splash screen won't show on back button press
        //navigation to Home page.
          builder: (context) {
            return HomePage();
          }));
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        body: Container(
            padding: EdgeInsets.all(40),
            alignment: Alignment.center,
            child: Column(mainAxisAlignment: MainAxisAlignment.center,
                //vertically align center
                children: <Widget>[
                  SizedBox(height: 30,),
                  Container(
                     child: Column(
                       children: [
                         Text("أَيُّ آيَةٍ مِنْ آيَاتِ",style: TextStyle(color: Colors.black,fontSize: 40,fontWeight: FontWeight.bold),),
                         Text("الْقُرْآنِ الْكَرِيْمِ",style: TextStyle(color: Colors.black,fontSize: 40,fontWeight: FontWeight.bold),),
                         Text("٦٢٣٦",style: TextStyle(color: Colors.black,fontSize: 40,fontWeight: FontWeight.bold),),
                         Text("تَطْلُبْ؟"  ,style: TextStyle(color: Colors.black,fontSize: 40,fontWeight: FontWeight.bold),),
                         SizedBox(height: 30,),
                         Text("بقلم: المعلم عبد الكريم سعيد  (الأوغندي)" ,style: TextStyle(color: Colors.black,fontSize: 18,fontWeight: FontWeight.bold),),
                       ],
                     ),
                    // child: SizedBox(
                    //     height: 200,
                    //     width: 300,
                    //     child: Image.asset("assets/images/title.png")),
                  ),
                  SizedBox(height: 30,),
                  // Container(
                  //   child: SizedBox(
                  //       height: 200,
                  //       width: 200,
                  //       child: Image.asset("assets/images/logo.png")),
                  // ),
                  //Spacer(),
                  SizedBox(height: 30,),
                  Text("QURAN VERSE INDEX",style: TextStyle(color: Colors.black,fontSize: 20,fontWeight: FontWeight.bold),),
                ])));
  }
}
