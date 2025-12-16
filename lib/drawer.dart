import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.blue),
            child: Text(
              'Danh sách bài tập',
              style: TextStyle(color: Colors.white, fontSize: 22),
            ),
          ),

          _drawerItem(
            context,
            icon: Icons.dashboard,
            title: 'Layout',
            route: '/layout',
          ),
          _drawerItem(
            context,
            icon: Icons.exposure_plus_1,
            title: 'Đếm số',
            route: '/counter',
          ),
          _drawerItem(
            context,
            icon: Icons.timer,
            title: 'Đếm thời gian',
            route: '/timer',
          ),
          _drawerItem(
            context,
            icon: Icons.monitor_weight,
            title: 'BMI',
            route: '/bmi',
          ),
          _drawerItem(
            context,
            icon: Icons.feedback,
            title: 'Gửi phản hồi',
            route: '/feedback',
          ),
          _drawerItem(
            context,
            icon: Icons.shopping_cart,
            title: 'Shopping',
            route: '/shopping',
          ),

          const Divider(),

          _drawerItem(
            context,
            icon: Icons.login,
            title: 'Form đăng nhập',
            route: '/login',
          ), // login riêng
          _drawerItem(
            context,
            icon: Icons.app_registration,
            title: 'Form đăng ký',
            route: '/register',
          ),
          _drawerItem(
            context,
            icon: Icons.person,
            title: 'Login & Profile',
            route: '/profile',
          ), // login & profile API
        ],
      ),
    );
  }

  Widget _drawerItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String route,
  }) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      onTap: () {
        Navigator.pop(context);
        Navigator.pushNamed(context, route);
      },
    );
  }
}
