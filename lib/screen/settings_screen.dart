import 'package:flutter/material.dart';
import '../widgets/common_header.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const CommonHeader(
          marketInfoText: "설정",
          subInfoText: "앱 환경 설정 및 계정 관리",
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const Text(
                "계정",
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87),
              ),
              const SizedBox(height: 8),
              _SettingTile(
                icon: Icons.person_outline,
                title: "회원정보 수정",
                onTap: () {},
              ),
              _SettingTile(
                icon: Icons.logout,
                title: "로그아웃",
                onTap: () {},
              ),
              const SizedBox(height: 24),
              const Text(
                "앱 설정",
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87),
              ),
              const SizedBox(height: 8),
              _SettingTile(
                icon: Icons.notifications_outlined,
                title: "알림 설정",
                onTap: () {},
              ),
              _SettingTile(
                icon: Icons.info_outline,
                title: "버전 정보",
                onTap: () {},
              ),
              const SizedBox(height: 24),
              const Center(
                child: Text(
                  "도매가 실시간 분석 © 2025",
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),
              )
            ],
          ),
        ),
      ],
    );
  }
}

class _SettingTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _SettingTile({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFF7AA500)),
      title: Text(title),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      tileColor: Colors.white,
    );
  }
}
