
import 'package:flutter/material.dart';

void main() {
  runApp(const ChequeWriterApp());
}

class ChequeWriterApp extends StatelessWidget {
  const ChequeWriterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Cheque Writer',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF123B63),
        ),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FB),
      appBar: AppBar(
        backgroundColor: const Color(0xFF123B63),
        foregroundColor: Colors.white,
        title: const Text(
          'Cheque Writer',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            const Text(
              'Welcome!',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xFF123B63),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Write your cheques easily and accurately.',
              style: TextStyle(fontSize: 15, color: Colors.grey),
            ),
            const SizedBox(height: 30),
            Card(
              elevation: 2,
              child: ListTile(
                leading: const Icon(
                  Icons.edit_document,
                  color: Color(0xFF123B63),
                  size: 32,
                ),
                title: const Text('Write New Cheque'),
                subtitle: const Text('Convert amount into words'),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {},
              ),
            ),
            Card(
              elevation: 2,
              child: ListTile(
                leading: const Icon(
                  Icons.history,
                  color: Color(0xFF123B63),
                  size: 32,
                ),
                title: const Text('Cheque History'),
                subtitle: const Text('View previous cheques'),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {},
              ),
            ),
          ],
        ),
      ),
    );
  }
}
