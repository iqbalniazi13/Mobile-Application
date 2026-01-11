import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '7 Widgets App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('7 Widgets Demo')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 1. Text Widget
            const Text('Hello Flutter!', style: TextStyle(fontSize: 24)),

            // 2. Image Widget
            Image.network(
              'https://pin.it/2ogbtTFzQ',
              width: 200,
              height: 80,
            ),

            // 3. ElevatedButton Widget
            ElevatedButton(onPressed: null, child: const Text('Submit')),

            // 4. TextField Widget
            TextField(
              decoration: InputDecoration(
                hintText: 'Enter text',
                border: OutlineInputBorder(),
              ),
            ),

            // 5. Icon Widget
            const Icon(Icons.favorite, color: Colors.red, size: 50),

            // 6. Container Widget (NOT const because of 'color')
            Container(
              width: 150,
              height: 50,
              color: Colors.amber,
              child: const Center(child: Text('Container')),
            ),

            // 7. SizedBox Widget
            SizedBox(height: 20, child: LinearProgressIndicator()),
          ],
        ),
      ),
    );
  }
}
