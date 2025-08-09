import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // 이 부분을 추가하여 디버그 배너를 숨깁니다.
      debugShowCheckedModeBanner: false,
      title: 'SNS 리스트',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    //return const Placeholder();
    return Scaffold(
      appBar: _buildAppBar(), //외부 _buildAppBar()로 분리예정
      body: Column(
        children: [
          _buildSearchTextField(), //외부 _buildSearchTextField()로 분리
          SizedBox(height: 16), // 여백 높이 16 지정
          _buildMessageList(), //외부 _buildMessageList()로 분리
        ],
      ),
    );
  }
  Container _buildSearchTextField() {// 메세지 검색어 입력 부분(아래)
    return Container(
      child: TextField(
        decoration: InputDecoration(
          hintText: '검색어를 입력하세요',
          prefixIcon: const Icon(Icons.search),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10.0)),
        ),
      ),
    );
  }
  Expanded _buildMessageList() {// 메세지 리스트 부분(아래)
    //ListView라는 위젯을 사용하기 전에 내용이 길이나 높이가 화면보다 클 때, 스크롤을 자동으로 생성해 주는 Expanded 위젯으로 감싼다.(아래)
    return Expanded(
      child: ListView.builder(
        itemCount: 5,
        itemBuilder: (BuildContext context, int index) {
          return Card(// 리스트 뷰 아이템을 카드로 감싸면, 디자인을 향상 시킬 수 있다.
            child: ListTile(title: Text('SNS $index')),
          );
        },
      ),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      title: Text('SNS 리스트'),
      centerTitle: true, //타이틀을 가운데로 정렬
      titleTextStyle: TextStyle(
        // AppBar의 타이틀 텍스트 스타일을 설정합니다.
        color: Colors.white, //타이틀 색상을 흰색으로
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
      // *제미나이에 AppBar에 색상은 deepPurple에서 amber로, 방향은 topLeft에서 bottomRight로 그라데이션을 추가하고, 그림자 효과를 추가해줘. 라고 요청
      flexibleSpace: Container(
        // flexibleSpace를 사용하여 그라데이션 배경 추가
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.deepPurple, Colors.amber], // 시작 색상과 끝 색상
            begin: Alignment.topLeft, // 그라데이션 시작 위치
            end: Alignment.bottomRight, // 그라데이션 끝 위치
          ),
        ),
      ),
      elevation: 4.0, // AppBar에 그림자 효과를 추가합니다. (기본값은 4.0)
    );
  }
}
