import 'dart:async';
import 'dart:io';

import 'package:quranverseindex3/presentation/chapters.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';

import '../utils/colors.dart';


class ChapterCard extends StatefulWidget {
  late Chapter chapter;

  ChapterCard(this.chapter);
  @override
  _ChapterCardState createState() => _ChapterCardState();
}

class _ChapterCardState extends State<ChapterCard> {
  String pathPDF = "";


  @override
  void initState() {
    super.initState();


  }


  Future<File> fromAsset(String asset, String filename) async {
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

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onDoubleTap: () {},
      onTap: () async {
        await fromAsset(widget.chapter.path, 'chapter.pdf').then((f) {
          setState(() {
            pathPDF = f.path;
          });
        });
        if (pathPDF.isNotEmpty) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => PDFScreen(path: pathPDF,chapter: widget.chapter,),
            ),
          );
        }
      },
      child: Container(

        child:Column(
          children: [
            Container(
              color: AppColors.bodyBackColor,
              padding: EdgeInsets.symmetric(vertical: 20,horizontal: 20),
              margin: EdgeInsets.symmetric(horizontal: 1.0,vertical: 0),
              child: Row(
                children: [



                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 0.0, horizontal: 5),
                    child: Text((widget.chapter.numberEng).toString(),style: TextStyle(color: AppColors.maincolor,fontSize: 16,fontWeight: FontWeight.bold)),
                    // Icon(
                    //   Icons.read_more,color: AppColors.maincolor,
                    // ),
                  ),
                  Spacer(),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(widget.chapter.title,style: TextStyle(color: AppColors.maincolor)),
                      //Text("هذه هي المقدمة",style: TextStyle(color: AppColors.maincolor))
                    ],
                  ),
                  SizedBox(
                    width: 30.0,
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("( "+widget.chapter.number ,style: TextStyle(color: AppColors.maincolor)),
                    ],
                  ),
                ],
              ),
            ),
            Container(height: 1.0,color: Colors.white12,)
          ],
        ),
      ),
    );
  }
}



class IndexCard extends StatefulWidget {
  late VolumeIntro intro;

  IndexCard(this.intro);
  @override
  _IndexCardState createState() => _IndexCardState();
}

class _IndexCardState extends State<IndexCard> {



  @override
  void initState() {
    super.initState();


  }


  Future<File> fromAsset(String asset, String filename) async {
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

  @override
  Widget build(BuildContext context) {
    return  GestureDetector(
      onDoubleTap: () {},
      onTap: () async {
        String filepath;
        await fromAsset(widget.intro.path, 'chapter.pdf').then((f) {

          filepath = f.path;
          if (filepath.isNotEmpty) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => PDFScreen2(path: filepath,intro: widget.intro,),
              ),
            );
          }
        });

      },
      child: Container(
        child:Column(
          children: [
            Container(
              color: AppColors.bodyBackColor,
              padding: EdgeInsets.symmetric(vertical: 30,horizontal: 20),
              margin: EdgeInsets.symmetric(horizontal: 1.0,vertical: 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Icon(Icons.book_outlined,color: Colors.white,),SizedBox(width: 20,),
                  Text(widget.intro.title,style: TextStyle(color: AppColors.maincolor)),
                  SizedBox(
                    width: 30.0,
                  ),
                ],
              ),
            ),
            Container(height: 1.0,color: Colors.white12,)
          ],
        ),
      ),
    );
  }
}



class PDFScreen extends StatefulWidget {
  final String? path;
  late Chapter chapter;

  PDFScreen({Key? key, this.path,required this.chapter}) : super(key: key);

  _PDFScreenState createState() => _PDFScreenState();
}


class _PDFScreenState extends State<PDFScreen> with WidgetsBindingObserver {
  final Completer<PDFViewController> _controller =
  Completer<PDFViewController>();
  String pathPDF = "";
  int? pages = 0;
  int? currentPage = 0;
  bool isReady = false;
  String errorMessage = '';

  late int chapterNo;
  late int nextchapterNo;
  late int previousChapterNo;
  late Chapter prevChapter;
  late Chapter nextChapter;
  List<Chapter> allchapters=Book.chapters;


  @override
  void initState() {
    super.initState();
    chapterNo=widget.chapter.numberEng;
    nextchapterNo= chapterNo<28?chapterNo+1:chapterNo;
    previousChapterNo= chapterNo>1?chapterNo-1:chapterNo;
    prevChapter=Book.chapters.where((c) => c.numberEng == previousChapterNo).toList().first;
    nextChapter=Book.chapters.where((c) => c.numberEng == nextchapterNo).toList().first;

    print("current "+chapterNo.toString()+ " next "+nextchapterNo.toString()+" previous"+previousChapterNo.toString());
  }

  Future<File> fromAsset(String asset, String filename) async {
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        foregroundColor: Colors.white,
        backgroundColor: AppColors.mainBackColor,
        title:Container(
          child: Row(
            children: [
              IconButton(
                icon: Icon(Icons.skip_previous,color: Colors.white,),
                onPressed: () async {

                  await fromAsset(prevChapter.path, 'chapter.pdf').then((f) {
                    setState(() {
                      pathPDF = f.path;
                    });
                  });
                  if (pathPDF.isNotEmpty) {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => PDFScreen(path: pathPDF,chapter: prevChapter,),
                      ),
                    );
                  }
                },
              ),
              Spacer(),
              Container(
                child: Text(widget.chapter.title,style: TextStyle(overflow:TextOverflow.ellipsis,color: Colors.white),)
              ),
              Spacer(),
              IconButton(
                icon: Icon(Icons.skip_next),
                onPressed: () async {

                  await fromAsset(nextChapter.path, 'chapter.pdf').then((f) {
                    setState(() {
                      pathPDF = f.path;
                    });
                  });
                  if (pathPDF.isNotEmpty) {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => PDFScreen(path: pathPDF,chapter: nextChapter,),
                      ),
                    );
                  }
                },
              )
            ],
          ),
        ) ,


      ),
      body: Stack(
        children: <Widget>[
          PDFView(
            filePath: widget.path,
            enableSwipe: true,
            swipeHorizontal: false,
            autoSpacing: false,
            pageFling: true,
            pageSnap: true,
            defaultPage: 0,
            fitPolicy: FitPolicy.BOTH,
            preventLinkNavigation:
            false, // if set to true the link is handled in flutter
            onRender: (_pages) {
              setState(() {
                pages = _pages;
                isReady = true;
              });
            },
            onError: (error) {
              setState(() {
                errorMessage = error.toString();
              });
              print(error.toString());
            },
            onPageError: (page, error) {
              setState(() {
                errorMessage = '$page: ${error.toString()}';
              });
              print('$page: ${error.toString()}');
            },
            onViewCreated: (PDFViewController pdfViewController) {
              _controller.complete(pdfViewController);
            },
            onLinkHandler: (String? uri) {
              print('goto uri: $uri');
            },
            onPageChanged: (int? page, int? total) {
              print('page change: $page/$total');
              setState(() {
                currentPage = page;
              });
            },
          ),
          errorMessage.isEmpty
              ? !isReady
              ? Center(
            child: CircularProgressIndicator(),
          )
              : Container()
              : Center(
            child: Text(errorMessage),
          )
        ],
      ),
      // floatingActionButton: FutureBuilder<PDFViewController>(
      //   future: _controller.future,
      //   builder: (context, AsyncSnapshot<PDFViewController> snapshot) {
      //     if (snapshot.hasData) {
      //       return FloatingActionButton.extended(
      //         label: Text("Go to ${pages! ~/ 2}"),
      //         onPressed: () async {
      //           await snapshot.data!.setPage(pages! ~/ 2);
      //         },
      //       );
      //     }
      //
      //     return Container();
      //   },
      // ),
    );
  }
}


class PDFScreen2 extends StatefulWidget {
  final String path;
  late VolumeIntro intro;

  PDFScreen2({Key? key, required this.path,required this.intro}) : super(key: key);

  _PDFScreen2State createState() => _PDFScreen2State();
}


class _PDFScreen2State extends State<PDFScreen2> with WidgetsBindingObserver {
  final Completer<PDFViewController> _controller =
  Completer<PDFViewController>();
  String pathPDF = "";
  int? pages = 0;
  int? currentPage = 0;
  bool isReady = false;
  String errorMessage = '';

  late int chapterNo;
  late int nextchapterNo;
  late int previousChapterNo;
  late Chapter prevChapter;
  late Chapter nextChapter;
  List<Chapter> allchapters=Book.chapters;


  @override
  void initState() {
    super.initState();

  }

  Future<File> fromAsset(String asset, String filename) async {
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        foregroundColor: Colors.white,
        backgroundColor: AppColors.mainBackColor,
        title:Container(
          child: Row(
            children: [
              Container(
                width: 250,
                  child: Text(widget.intro.title,style: TextStyle(overflow:TextOverflow.ellipsis),)
              ),

            ],
          ),
        ) ,


      ),
      body: Stack(
        children: <Widget>[
          PDFView(
            filePath: widget.path,
            enableSwipe: true,
            swipeHorizontal: false,
            autoSpacing: false,
            pageFling: true,
            pageSnap: true,
            defaultPage: 0,
            fitPolicy: FitPolicy.BOTH,
            preventLinkNavigation:
            false, // if set to true the link is handled in flutter
            onRender: (_pages) {
              setState(() {
                pages = _pages;
                isReady = true;
              });
            },
            onError: (error) {
              setState(() {
                errorMessage = error.toString();
              });
              print(error.toString());
            },
            onPageError: (page, error) {
              setState(() {
                errorMessage = '$page: ${error.toString()}';
              });
              print('$page: ${error.toString()}');
            },
            onViewCreated: (PDFViewController pdfViewController) {
              _controller.complete(pdfViewController);
            },
            onLinkHandler: (String? uri) {
              print('goto uri: $uri');
            },
            onPageChanged: (int? page, int? total) {
              print('page change: $page/$total');
              setState(() {
                currentPage = page;
              });
            },
          ),
          errorMessage.isEmpty
              ? !isReady
              ? Center(
            child: CircularProgressIndicator(),
          )
              : Container()
              : Center(
            child: Text(errorMessage),
          )
        ],
      ),
      // floatingActionButton: FutureBuilder<PDFViewController>(
      //   future: _controller.future,
      //   builder: (context, AsyncSnapshot<PDFViewController> snapshot) {
      //     if (snapshot.hasData) {
      //       return FloatingActionButton.extended(
      //         label: Text("Go to ${pages! ~/ 2}"),
      //         onPressed: () async {
      //           await snapshot.data!.setPage(pages! ~/ 2);
      //         },
      //       );
      //     }
      //
      //     return Container();
      //   },
      // ),
    );
  }
}