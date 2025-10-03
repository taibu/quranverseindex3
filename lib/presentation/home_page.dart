import 'package:flutter/material.dart';
import 'package:quranverseindex3/utils/colors.dart';
import 'author_page.dart';
import 'chapter_card_widget.dart';
import 'chapters.dart';

class HomePage extends StatefulWidget {
  final int initialTabIndex;
  const HomePage({Key? key, this.initialTabIndex = 0}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<String> _tabs = [
    "Contents",
    "Volume 1",
    "Volume 2",
    "Volume 3",
    "Volume 4",
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: _tabs.length,
      vsync: this,
      initialIndex: widget.initialTabIndex,
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<Widget> _tabPages() => [
    ContentsPage(),
    VolumePage(intro: VolumeOne.intro, chapters: VolumeOne.chapters),
    VolumePage(intro: VolumeTwo.intro, chapters: VolumeTwo.chapters),
    VolumePage(intro: VolumeThree.intro, chapters: VolumeThree.chapters),
    VolumePage(intro: VolumeFour.intro, chapters: VolumeFour.chapters),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          SliverAppBar(
            pinned: true,
            centerTitle: true,
            backgroundColor: AppColors.mainBackColor,
            title: Text(
              "QURAN VERSE INDEX",
              style: TextStyle(
                color: AppColors.maincolor,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            actions: [
              PopupMenuButton(
                color: Colors.white,
                itemBuilder: (context) => [
                  const PopupMenuItem(
                    child: Text('About the Author'),
                    value: 'about',
                  ),
                ],
                onSelected: (value) async {
                  if (value == 'about') {
                    String pathPDF = "";
                    await Book.fromAsset("Data/files/abouauthor.pdf", 'abauthor.pdf')
                        .then((f) => pathPDF = f.path);

                    if (pathPDF.isNotEmpty) {
                      showDialog(
                        context: context,
                        builder: (context) => Author(path: pathPDF),
                      );
                    }
                  }
                },
              ),
            ],
              bottom: PreferredSize(
                preferredSize: const Size.fromHeight(48),
                child: TabBar(
                  controller: _tabController,
                  isScrollable: true,
                  indicatorColor: AppColors.maincolor,
                  labelColor: AppColors.maincolor,
                  unselectedLabelColor: Colors.white60,
                  tabs: _tabs.map((t) => Tab(text: t)).toList(),
                ),
              ),
          ),
        ],
        body: TabBarView(
          controller: _tabController,
          children: _tabPages(),
        ),
      ),
    );
  }
}

class VolumePage extends StatelessWidget {
  final VolumeIntro intro;
  final List<Chapter> chapters;

  const VolumePage({Key? key, required this.intro, required this.chapters}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(8),
      itemCount: chapters.length,
      itemBuilder: (context, index) {
        return ChapterCard(chapters[index]);
      },
    );
  }
}

class ContentsPage extends StatelessWidget {
  const ContentsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final allVolumes = [
      VolumeZero.intro,
      VolumeOne.intro,
      VolumeTwo.intro,
      VolumeThree.intro,
      VolumeFour.intro,
      VolumeFive.intro,
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(8),
      itemCount: allVolumes.length,
      itemBuilder: (context, index) {
        return IndexCard(allVolumes[index]);
      },
    );
  }
}
