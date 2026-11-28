import 'package:flutter/material.dart';

void main() {
  runApp(const OpMatkaApp());
}

class OpMatkaApp extends StatelessWidget {
  const OpMatkaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Op Matka',
      theme: ThemeData.dark().copyWith(
        primarySwatch: Colors.orange,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.orange,
          titleTextStyle: TextStyle(color: Colors.white, fontSize: 20),
        ),
      ),
      home: const MatkaHomePage(),
    );
  }
}

class MatkaHomePage extends StatefulWidget {
  const MatkaHomePage({super.key});

  @override
  State<MatkaHomePage> createState() => _MatkaHomePageState();
}

class _MatkaHomePageState extends State<MatkaHomePage> {
  final TextEditingController _numberController = TextEditingController();
  String _result = "";
  String _status = ""; 
  bool _isLoading = false;

  void _playGame() {
    setState(() {
      _isLoading = true;
      _result = "";
      _status = "";
    });

    Future.delayed(const Duration(seconds: 2), () {
      int generatedNumber = DateTime.now().millisecond % 10; 
      
      String userNumber = _numberController.text.trim();
      
      if (userNumber.isEmpty) {
        setState(() {
          _isLoading = false;
          _result = "Please enter a number!";
          _status = "";
        });
        return;
      }

      setState(() {
        _isLoading = false;
        _result = "Generated Number: $generatedNumber";
        
        if (int.tryParse(userNumber) == generatedNumber) {
          _status = "🎉 You Won! 🎉";
        } else {
          _status = "😢 Better Luck Next Time";
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Op Matka'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Card(
              color: Colors.grey[800],
              child: const ListTile(
                leading: Icon(Icons.info_outline, color: Colors.orange),
                title: Text("Current Round"),
                subtitle: Text("Open: Closed | Close: Open"),
              ),
            ),
            const SizedBox(height: 20),

            TextField(
              controller: _numberController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Enter Your Number (0-9)",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.numbers),
              ),
            ),
            const SizedBox(height: 20),

            ElevatedButton.icon(
              onPressed: _isLoading ? null : _playGame,
              icon: _isLoading 
                  ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
                  : const Icon(Icons.play_arrow),
              label: Text(_isLoading ? "Generating..." : "Place Bet"),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                backgroundColor: Colors.orange,
              ),
            ),
            const SizedBox(height: 20),

            if (_result.isNotEmpty)
              AnimatedContainer(
                duration: const Duration(milliseconds: 500),
                curve: Curves.easeInOut,
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: _status.contains("Won") ? Colors.green.withOpacity(0.2) : Colors.red.withOpacity(0.2),
                  border: Border.all(color: _status.contains("Won") ? Colors.green : Colors.red),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Result: $_result", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Text(_status, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: _status.contains("Won") ? Colors.greenAccent : Colors.redAccent)),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}