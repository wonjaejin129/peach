 import 'dart:convert';
 import 'package:http/http.dart' as http;

 class ApiService {
   static const String _baseUrl = 'http://YOUR_PC_IP_ADDRESS:3001/api/';

   // 로그인 함수
   static Future<void> login(String email, String password) async {
     final url = Uri.parse('${_baseUrl}login');

    try {
       final response = await http.post(
         url,
         headers: {
          'Content-Type': 'application/json',
         },
         body: jsonEncode({
           'email': email,
           'password': password,
         }),
       );

       if (response.statusCode == 200) {
         // 성공적으로 응답을 받았을 때
        final responseData = jsonDecode(response.body);
        if (responseData['success'] == true) {
           print('로그인 성공!');
           print('사용자 정보: ${responseData['user']}');
         } else {
           print('로그인 실패: ${responseData['message']}');
         }
      } else {
        // 서버가 에러 응답을 보냈을 때
         print('서버 에러: ${response.statusCode}');
       }
     } catch (e) {
       // 네트워크 요청 자체가 실패했을 때
       print('네트워크 요청 실패: $e');
     }
   }
 }