 import 'package:flutter/material.dart';
 import 'package:peaches/screen/realtime_screen.dart';
 import 'screen/login_screen.dart';
 import 'screen/register_screen.dart';

 // 1. 우리가 만든 api_service.dart 파일을 가져옵니다.
 // (api_service.dart 파일이 lib 폴더에 있다고 가정합니다.)
 import 'api_service.dart';

 void main() async { // 2. main 함수를 'async'로 만들어주세요.
   // 3. 아래 한 줄은 플러터 앱이 시작되기 전에 코드를 실행하기 위해 필요합니다.
   WidgetsFlutterBinding.ensureInitialized();

   print("--- API 연결 테스트 시작 ---");
   // 4. 여기서 실제로 로그인 함수를 호출해서 연결을 테스트합니다.
   await ApiService.login('test@example.com', 'password123');
   print("--- API 연결 테스트 완료 ---");

   // 이 줄은 원래 있던 그대로 둡니다.
   runApp(const MyApp());
 }

 class MyApp extends StatelessWidget {
   const MyApp({super.key});
   @override
   Widget build(BuildContext context) {
     return MaterialApp(
       title: '도매시장 실시간 분석',
     debugShowCheckedModeBanner: false,
       theme: ThemeData(
         primaryColor: const Color(0xFF198C4E),
         colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF198C4E)),
         useMaterial3: true,
       ),
       initialRoute: '/login',
       routes: {
         '/login': (_) => const LoginScreen(),
         '/register': (_) => const RegisterScreen(),
         '/search': (_) => const RealtimeMarketScreen(),
       },
     );
   }
 }