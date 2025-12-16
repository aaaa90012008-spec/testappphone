import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  final Map<String, dynamic> user;
  const ProfilePage({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Thông tin cá nhân"),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 60,
              backgroundImage: NetworkImage(user["image"]),
            ),
            SizedBox(height: 15),
            Text(
              "${user["firstName"]} ${user["lastName"]}",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 5),
            Text(user["email"], style: TextStyle(fontSize: 16)),
            Divider(height: 40),
            _buildInfoCard("Thông tin cơ bản", [
              "Tuổi: ${user["age"]}",
              "Giới tính: ${user["gender"]}",
              "Username: ${user["username"]}",
              "SĐT: ${user["phone"]}",
            ]),
            _buildInfoCard("Địa chỉ", [
              user["address"]["address"],
              "${user["address"]["city"]}, ${user["address"]["country"]}",
              "Mã bưu điện: ${user["address"]["postalCode"]}",
            ]),
            _buildInfoCard("Công ty", [
              user["company"]["name"],
              "Vị trí: ${user["company"]["title"]}",
              "Phòng ban: ${user["company"]["department"]}",
            ]),
            _buildInfoCard("Ngân hàng", [
              "Số thẻ: ${user["bank"]["cardNumber"]}",
              "Hết hạn: ${user["bank"]["cardExpire"]}",
              "Loại thẻ: ${user["bank"]["cardType"]}",
            ]),
            _buildInfoCard("Crypto", [
              "Coin: ${user["crypto"]["coin"]}",
              "Wallet: ${user["crypto"]["wallet"]}",
            ]),
            SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: Icon(Icons.logout),
              label: Text("Đăng xuất"),
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 50),
                backgroundColor: Colors.redAccent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(String title, List<String> items) {
    return Card(
      margin: EdgeInsets.only(bottom: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 4,
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            ...items.map(
              (e) => Padding(
                padding: EdgeInsets.symmetric(vertical: 4),
                child: Text(e, style: TextStyle(fontSize: 15)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
