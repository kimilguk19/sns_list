import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // 이 위젯은 애플리케이션의 루트입니다.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // 이 부분은 애플리케이션의 테마입니다.
        //
        // 다음을 시도해 보세요: "flutter run"으로 애플리케이션을 실행합니다.
        // 애플리케이션에 보라색 툴바가 표시됩니다. 그런 다음 앱을 종료하지 않고
        // 아래 colorScheme의 seedColor를 Colors.green으로 변경한 다음
        // "핫 리로드"를 호출합니다 (변경 사항을 저장하거나 Flutter 지원 IDE에서
        // "핫 리로드" 버튼을 누르거나 앱을 시작하는 데 명령줄을 사용한 경우 "r"을 누릅니다).
        //
        // 카운터가 0으로 다시 설정되지 않았습니다. 애플리케이션
        // 상태는 리로드 중에 손실되지 않습니다. 상태를 재설정하려면 대신 핫 재시작을
        // 사용합니다.
        //
        // 이것은 값뿐만 아니라 코드에도 적용됩니다. 대부분의 코드 변경 사항은
        // 핫 리로드만으로 테스트할 수 있습니다.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // 이 위젯은 애플리케이션의 홈페이지입니다. 상태 저장 위젯이므로
  // 모양에 영향을 미치는 필드가 포함된 State 객체(아래에 정의됨)가
  // 있습니다.

  // 이 클래스는 상태에 대한 구성입니다. 부모(이 경우 App 위젯)에서
  // 제공하고 State의 빌드 메서드에서 사용하는 값(이 경우 제목)을
  // 보유합니다. 위젯 하위 클래스의 필드는 항상 "final"로 표시됩니다.

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      // setState를 호출하면 Flutter 프레임워크에 이 State에서
      // 무언가가 변경되었음을 알리고, 이로 인해 아래의 빌드 메서드가 다시 실행되어
      // 디스플레이가 업데이트된 값을 반영할 수 있습니다. setState()를 호출하지 않고
      // _counter를 변경하면 빌드 메서드가 다시 호출되지 않으므로
      // 아무 일도 일어나지 않는 것처럼 보입니다.
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    // 이 메서드는 setState가 호출될 때마다 다시 실행됩니다(예: 위에서 수행한
    // _incrementCounter 메서드).
    //
    // Flutter 프레임워크는 빌드 메서드를 빠르게 다시 실행하도록 최적화되어 있으므로
    // 위젯의 인스턴스를 개별적으로 변경할 필요 없이 업데이트해야 하는 모든 것을
    // 다시 빌드할 수 있습니다.
    return Scaffold(
      appBar: AppBar(
        // 다음을 시도해 보세요: 여기의 색상을 특정 색상(예: Colors.amber)으로 변경하고
        // 핫 리로드를 트리거하여 다른 색상은 그대로 유지하면서 AppBar의 색상이
        // 변경되는 것을 확인합니다.
        backgroundColor: Theme
            .of(context)
            .colorScheme
            .inversePrimary,
        // 여기서는 App.build 메서드에서 만든 MyHomePage 객체의 값을 가져와
        // 앱바 제목을 설정하는 데 사용합니다.
        title: Text(widget.title),
      ),
      body: Center(
        // Center는 레이아웃 위젯입니다. 단일 자식을 사용하고
        // 부모의 가운데에 배치합니다.
        child: Column(
          // Column도 레이아웃 위젯입니다. 자식 목록을 사용하고
          // 세로로 정렬합니다. 기본적으로 자식에 맞게 가로 크기를 조정하고
          // 부모만큼 높이를 조정하려고 합니다.
          //
          // Column에는 크기를 조정하고 자식을 배치하는 방법을 제어하는 다양한
          // 속성이 있습니다. 여기서는 mainAxisAlignment를 사용하여 자식을 세로로
          // 가운데 정렬합니다. Column은 세로이므로 주 축은 세로 축입니다(교차 축은
          // 가로).
          //
          // 다음을 시도해 보세요: "debug painting"을 호출합니다(IDE에서 "Toggle Debug Paint"
          // 작업을 선택하거나 콘솔에서 "p"를 누릅니다). 각 위젯의 와이어프레임을
          // 확인합니다.
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('버튼을 누른 횟수:'),
            Text(
              '$_counter',
              style: Theme
                  .of(context)
                  .textTheme
                  .headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: '증가',
        child: const Icon(Icons.add),
      ), // 이 후행 쉼표는 빌드 메서드의 자동 서식을 더 좋게 만듭니다.
    );
  }
}