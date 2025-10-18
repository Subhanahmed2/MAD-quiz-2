import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: HomePage(),
    debugShowCheckedModeBanner: false,
  ));
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String userName = "Subhan"; // default name
  TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Profile Screen"),
      ),
      backgroundColor: Colors.amber,
      body: Container(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Image.asset(
              'assets/photo.jpg',
              width: 200,
              height: 200,
              fit: BoxFit.cover,
            ),
            RichText(
              text: TextSpan(
                style: const TextStyle(color: Colors.black),
                children: [
                  TextSpan(
                    text: "Subhan"\n',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 24,
                    ),
                  ),
                  const TextSpan(
                    text: '555722@students.riphah.edu.pk',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black54,
                    ),
                  ),
                ],
              ),
            ),
            Row(
              children: [
                ElevatedButton(onPressed: () {}, child: Text("Click")),
                TextButton(onPressed: () {}, child: Text("Click")),
              ],
            ),
            Container(
              margin: EdgeInsets.only(top: 20),
              padding: EdgeInsets.all(16),
              color: Colors.white,
              child: Text(
                "“Today is Saturday”",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black87,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(height: 20),
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                hintText: "Enter new name",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  userName = _controller.text;
                });
              },
              child: Text("Update Name"),
            ),
          ],
        ),
      ),
    );
  }
}
