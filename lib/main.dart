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
  String _searchQuery = ''; // 검색어를 저장할 변수
  // 고정된 데이터가 아닌 메세지 List를 생성
  late List<String> messageList; // 단 late로 나중에 값을 추가하겠다고 명시.
  late List<bool> _isFavoriteList; // 좋아요 버튼에 상태를 추가하기 위한 조기값없는 변수 선언
  // 클래스의 초기값을 설정하는 초기화 메서드로 앱 실행 시 자동 실행되는 함수이다.(생명주기함수)
  @override
  void initState() {
    super.initState(); // 항상 super.initState()를 먼저 호출해야 합니다.
    messageList = [
      "첫 번째 SNS 메시지입니다.",
      "두 번째 특별한 이야기",
      "세 번째 Flutter 개발 일기",
      "네 번째 맛집 탐방 후기",
      "다섯 번째 주말 계획 공유",
    ];
    _isFavoriteList = List.generate(messageList.length, (index) => false); // 기본값으로 false (좋아요 안 함) 설정
  }
  @override
  Widget build(BuildContext context) {
    //return const Placeholder();
    return Scaffold(
      appBar: _buildAppBar(), //외부 _buildAppBar()로 분리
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
      margin: EdgeInsets.all(16.0), // 모든 방향에 16.0의 마진을 적용합니다.
      decoration: BoxDecoration(
        color: Colors.deepPurple[300], // 배경색을 deepPurple[300]으로 설정합니다.
        borderRadius: BorderRadius.circular(20.0), // 모든 모서리를 20.0의 반지름으로 둥글게 만듭니다.
      ),
      child: TextField(
        // onChanged 이벤트 핸들러는 검색어가 변경될 때마다 익명 함수를 호출하며,
        onChanged: (value) {
          setState(() { // setState 함수는 변수값 변경 시 화면을 자동으로 재생 시켜준다.
            _searchQuery = value;
          });
        },
        cursorColor: Colors.white, // 커서 색상을 흰색으로 설정합니다.
        style: TextStyle(color: Colors.white), // 텍스트 스타일을 흰색으로 설정합니다.
        decoration: InputDecoration(
          hintStyle: TextStyle(color: Colors.white), // 힌트 텍스트 스타일을 흰색으로 설정합니다.
          hintText: '검색어를 입력하세요',
          prefixIcon: const Icon(Icons.search, color: Colors.white), // 검색 아이콘,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(20.0), borderSide: BorderSide.none),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.deepOrange, width: 2.0),
            borderRadius: BorderRadius.circular(20.0),
          ),
        ),
      ),
    );
  }
  Expanded _buildMessageList() {// 메세지 리스트 부분(아래)
    // 검색된 messageList 값을 지정. chain 함수는 앞에서 부터 실행-해석한다.
    List<String> filteredList = messageList.where((item) => item.toLowerCase().contains(_searchQuery.toLowerCase())).toList();
    //ListView라는 위젯을 사용하기 전에 내용이 길이나 높이가 화면보다 클 때, 스크롤을 자동으로 생성해 주는 Expanded 위젯으로 감싼다.(아래)
    return Expanded(
      child: ListView.builder(
        itemCount: filteredList.length,
        itemBuilder: (BuildContext context, int index) {
          return Card(// 리스트 뷰 아이템을 카드로 감싸면, 디자인을 향상 시킬 수 있다.
            color: index % 2 == 0
                ? Colors.amber[200]
                : Colors.deepPurple[200], // 3항연산자, 짝수면 앞이 실행됨.
            elevation: 4.0, // 그림자 효과를 추가합니다.
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20.0),
            ),
            child: ListTile(
              leading: CircleAvatar(
                child: Icon(Icons.person, color: Colors.white),
                backgroundColor: Colors.pink[400],
              ),
              title: Text('SNS $index', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.deepPurple)),
              subtitle: Text(filteredList[index]),
              trailing: IconButton(
                icon: Icon(_isFavoriteList[index] ? Icons.favorite : Icons.favorite_border,
                  color: _isFavoriteList[index] ? Colors.red : Colors.deepPurple,),
                onPressed: () { // onPressed()은 외부함수로 만들지 않고, 익명함수로 대체 () {}
                  // setState 함수는 변수값 변경 시 화면을 자동으로 재생 시켜준다.
                  setState(() {
                    _isFavoriteList[index] = !_isFavoriteList[index];
                  });
                },
              ),
            ),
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
      shadowColor: Colors.black, // 그림자 색상,
    );
  }
}
