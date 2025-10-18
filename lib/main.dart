import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ListView dengan Dialog',
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  final List<Map<String, dynamic>> appList = [
    {
      'title': 'Native App',
      'subtitle': 'Android, iOS',
      'color': Colors.red,
      'details': 'Android, iOS\nJava, Kotlin, Swift, C#',
    },
    {
      'title': 'Hybrid App',
      'subtitle': 'Android, iOS, Web',
      'color': Colors.grey,
      'details': 'Android, iOS, Web\nJavascript, Dart',
    },
  ];

  void showAppDetail(BuildContext context, Map<String, dynamic> app) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text('Detail'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                app['title'],
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: app['color'],
                ),
              ),
              const SizedBox(height: 8),
              Text(app['details']),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text(
                'Close',
                style: TextStyle(color: Colors.green),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ListView dengan Dialog'),
        backgroundColor: Colors.blue,
      ),
      body: ListView.builder(
        itemCount: appList.length,
        itemBuilder: (context, index) {
          final app = appList[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: app['color'],
            ),
            title: Text(
              app['title'],
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(app['subtitle']),
            onTap: () => showAppDetail(context, app),
          );
        },
      ),
    );
  }
}