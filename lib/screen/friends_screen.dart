import 'package:flutter/material.dart';
import '../widgets/common_header.dart';

class FriendsScreen extends StatelessWidget {
  const FriendsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const CommonHeader(
          marketInfoText: "친구관리",
          subInfoText: "친구 추가 및 채팅 관리",
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.person_add_alt_1_outlined),
                  label: const Text("친구 추가"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFB5CA70),
                    foregroundColor: Colors.white,
                    minimumSize: const Size(double.infinity, 45),
                  ),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: ListView.builder(
                    itemCount: 5,
                    itemBuilder: (context, index) => Card(
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                        side: BorderSide(color: Colors.grey.shade300),
                      ),
                      child: ListTile(
                        leading: const CircleAvatar(
                          backgroundColor: Color(0xFFB5CA70),
                          child: Icon(Icons.person, color: Colors.white),
                        ),
                        title: Text("친구 ${index + 1}"),
                        subtitle: const Text("최근 대화 없음"),
                        trailing: IconButton(
                          icon: const Icon(Icons.chat_outlined,
                              color: Color(0xFF7AA500)),
                          onPressed: () {},
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
