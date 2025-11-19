import 'dart:async';
import 'package:flutter/material.dart';
import 'package:english_words/english_words.dart';

// sum
int sum(int a, int b) {
  return a + b;
}

void main() {
  var year = 1977;

  List<int> list = [1, 2, 3, 4, 5];
  for (int i = 0; i < list.length; i++) {
    print('number: ${list[i]}');
  }

  print('Hello, World!');
  print(sum(1, 2));
  print(year);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // 应用名称
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        // 主题颜色
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      // 应用首页路由
      // home: const MyHomePage(title: 'Home'),
      home: TestRoute(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  var a = 1;
  void _incrementCounter() {
    print(a);
    int? i;
    i = 10;
    print(i * 8);

    setState(() {
      // This call to setState tells the Flutter framework that something has
      // changed in this State, which causes it to rerun the build method below
      // so that the display can reflect the updated values. If we changed
      // _counter without calling setState(), then the build method would not be
      // called again, and so nothing would appear to happen.
      _counter++;
      print('incrementCounter...$_counter');
    });
  }

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      appBar: AppBar(
        // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(widget.title),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            // 轮播图展示
            CarouselWidget(
              items: [
                CarouselItem(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.blue.shade400, Colors.blue.shade700],
                      ),
                    ),
                    child: const Center(
                      child: Text(
                        '轮播图 1',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  onTap: () {
                    print('点击了第1张图');
                  },
                ),
                CarouselItem(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.purple.shade400,
                          Colors.purple.shade700,
                        ],
                      ),
                    ),
                    child: const Center(
                      child: Text(
                        '轮播图 2',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  onTap: () {
                    print('点击了第2张图');
                  },
                ),
                CarouselItem(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.orange.shade400,
                          Colors.orange.shade700,
                        ],
                      ),
                    ),
                    child: const Center(
                      child: Text(
                        '轮播图 3',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  onTap: () {
                    print('点击了第3张图');
                  },
                ),
                CarouselItem(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.green.shade400, Colors.green.shade700],
                      ),
                    ),
                    child: const Center(
                      child: Text(
                        '轮播图 4',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  onTap: () {
                    print('点击了第4张图');
                  },
                ),
              ],
              height: 200,
              autoPlay: true,
              autoPlayInterval: const Duration(seconds: 3),
            ),
            const SizedBox(height: 40),
            // 原有的计数器部分
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Echo(text: 'Hello World'),

                  const Text('You have pushed the button this many times:'),

                  Text(
                    '$_counter',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),

                  TextButton(
                    child: Text("open new route"),
                    onPressed: () {
                      //导航到新路由
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) {
                            return NewRoute();
                          },
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}

class Echo extends StatelessWidget {
  const Echo({
    super.key,
    required this.text,
    this.backgroundColor = Colors.grey, //默认为灰色
  });

  final String text;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(color: backgroundColor, child: Text(text)),
    );
  }
}

/// 轮播图项
class CarouselItem {
  final Widget child;
  final VoidCallback? onTap;

  CarouselItem({required this.child, this.onTap});
}

/// 轮播图组件
class CarouselWidget extends StatefulWidget {
  /// 轮播项列表
  final List<CarouselItem> items;

  /// 轮播图高度
  final double height;

  /// 是否自动播放
  final bool autoPlay;

  /// 自动播放间隔
  final Duration autoPlayInterval;

  /// 指示器位置
  final AlignmentGeometry indicatorAlignment;

  /// 指示器颜色
  final Color indicatorColor;

  /// 当前指示器颜色
  final Color activeIndicatorColor;

  const CarouselWidget({
    super.key,
    required this.items,
    this.height = 200,
    this.autoPlay = true,
    this.autoPlayInterval = const Duration(seconds: 3),
    this.indicatorAlignment = Alignment.bottomCenter,
    this.indicatorColor = Colors.white54,
    this.activeIndicatorColor = Colors.white,
  });

  @override
  State<CarouselWidget> createState() => _CarouselWidgetState();
}

class _CarouselWidgetState extends State<CarouselWidget> {
  late PageController _pageController;
  int _currentPage = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0);

    if (widget.autoPlay && widget.items.length > 1) {
      _startAutoPlay();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  /// 开始自动播放
  void _startAutoPlay() {
    _timer?.cancel();
    _timer = Timer.periodic(widget.autoPlayInterval, (timer) {
      if (_pageController.hasClients) {
        int nextPage = (_currentPage + 1) % widget.items.length;
        _pageController.animateToPage(
          nextPage,
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  /// 停止自动播放
  void _stopAutoPlay() {
    _timer?.cancel();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.items.isEmpty) {
      return SizedBox(
        height: widget.height,
        child: const Center(child: Text('暂无数据')),
      );
    }

    return SizedBox(
      height: widget.height,
      child: Stack(
        children: [
          // 轮播内容
          GestureDetector(
            onPanDown: (_) {
              // 用户开始触摸时暂停自动播放
              if (widget.autoPlay) {
                _stopAutoPlay();
              }
            },
            onPanEnd: (_) {
              // 用户结束触摸后恢复自动播放
              if (widget.autoPlay) {
                _startAutoPlay();
              }
            },
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              itemCount: widget.items.length,
              itemBuilder: (context, index) {
                final item = widget.items[index];
                return GestureDetector(onTap: item.onTap, child: item.child);
              },
            ),
          ),

          // 指示器
          if (widget.items.length > 1)
            Align(
              alignment: widget.indicatorAlignment,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(
                    widget.items.length,
                    (index) => Container(
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: _currentPage == index ? 24 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: _currentPage == index
                            ? widget.activeIndicatorColor
                            : widget.indicatorColor,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class NewRoute extends StatelessWidget {
  const NewRoute({super.key});

  void _onPressed({required String name}) {
    print("onPressed $name");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("New route")),
      body: Center(
        child: Column(
          children: [
            // Text
            RandomWordsWidget(),
            Text("This is new route"),
            Text("Hello world", textAlign: TextAlign.left),

            Text(
              "Hello world! I'm Jack. " * 8,
              style: TextStyle(fontSize: 20),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),

            Text("Hello world", textScaleFactor: 1.5),
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(text: "Home: "),
                  TextSpan(
                    text: "https://flutterchina.club",
                    style: TextStyle(color: Colors.blue),
                  ),
                ],
              ),
            ),
            DefaultTextStyle(
              //1.设置文本默认样式
              style: TextStyle(color: Colors.red, fontSize: 20.0),
              textAlign: TextAlign.start,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text("hello world"),
                  Text("I am Jack"),
                  Text(
                    "I am Jack",
                    style: TextStyle(
                      inherit: false, //2.不继承默认样式
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
            // Button
            ElevatedButton(
              child: Text("normal"),
              onPressed: () {
                print("normal");
              },
            ),
            OutlinedButton(
              child: Text("normal"),
              onPressed: () => _onPressed(name: "outlined"),
            ),
            IconButton(
              icon: Icon(Icons.thumb_up),
              onPressed: () => _onPressed(name: "thumb_up"),
            ),
            ElevatedButton.icon(
              icon: Icon(Icons.send),
              label: Text("发送"),
              onPressed: () => _onPressed(name: "send"),
            ),
            OutlinedButton.icon(
              icon: Icon(Icons.add),
              label: Text("添加"),
              onPressed: () => _onPressed(name: "add"),
            ),
            TextButton.icon(
              icon: Icon(Icons.info),
              label: Text("详情"),
              onPressed: () => _onPressed(name: "info"),
            ),
            ImageWidget(),
            AnimatedWidget(),
          ],
        ),
      ),
    );
  }
}

class RandomWordsWidget extends StatelessWidget {
  const RandomWordsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    // 生成随机字符串
    final wordPair = WordPair.random();
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Text(wordPair.toString()),
    );
  }
}

class ImageWidget extends StatelessWidget {
  const ImageWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      "assets/images/image_1.png",
      width: 100,
      height: 100,
      fit: BoxFit.cover,
    );
  }
}

// 动画
class AnimatedWidget extends StatefulWidget {
  const AnimatedWidget({super.key});

  @override
  State<AnimatedWidget> createState() => _AnimatedWidgetState();
}

class _AnimatedWidgetState extends State<AnimatedWidget> {
  bool _isExpanded = false;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _isExpanded = !_isExpanded;
        });
      },
      child: AnimatedContainer(
        duration: Duration(seconds: 2),
        width: _isExpanded ? 200 : 100,
        height: _isExpanded ? 200 : 100,
        color: Colors.red,
        padding: EdgeInsets.symmetric(
          horizontal: _isExpanded ? 80 : 0,
          vertical: _isExpanded ? 80 : 0,
        ),
        child: Column(
          children: [ImageWidget(), Text("Hello world"), Text("Hello world")],
        ),
      ),
    );
  }
}

// TEST
class TestRoute extends StatelessWidget {
  const TestRoute({super.key});

  void _onPressed({required String name}) {
    print("__onPressed $name");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("__")),
      body: Center(
        child: Column(
          children: [
            Text("text"),
            // Text("test2"),
            // ElevatedButton(
            //   child: Text("normal"),
            //   onPressed: () {
            //     _onPressed(name: "normal");
            //   },
            // ),
          ],
        ),
      ),
    );
  }
}
