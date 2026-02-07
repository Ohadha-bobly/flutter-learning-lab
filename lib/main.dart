import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Widget practice',
      theme: ThemeData(
        primaryColor: const Color(0xFF132361),
        scaffoldBackgroundColor: const Color.fromARGB(255, 209, 227, 236),
      ),
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color(0xFF132361),
          centerTitle: true,
          title: const Text(
            'Widget practice',
            style: TextStyle(color: Colors.white, fontSize: 24),
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Center(
                child: Text(
                  'This is a text widget with a custom style.',
                  style: TextStyle(
                    fontSize: 18,
                    color: Color(0xFF132361),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              Image.network(
                'https://images.unsplash.com/photo-1502673530728-f79b4cab31b1?q=80&w=870&auto=format&fit=crop',
              ),
              const SizedBox(height: 20),

              Image.asset(
                'images/lagos.avif',
                width: 200,
                height: 200,
              ),
              const SizedBox(height: 20),

              const TextField(
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.person),
                  labelText: 'Enter your name',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),

              const TextField(
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.email),
                  labelText: 'Enter your email',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),

              const TextField(
                obscureText: true,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.lock),
                  labelText: 'Enter your password',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  debugPrint('Button pressed');
                },
                child: const Text('Click me'),
              ),
              const SizedBox(height: 20),

              TextButton(
                onPressed: () {
                  debugPrint('Text button pressed');
                },
                child: const Text('Forgot password?'),
              ),
              const SizedBox(height: 20),

              IconButton(
                onPressed: () {
                  debugPrint('Icon button pressed');
                },
                icon: const Icon(Icons.thumb_up),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
