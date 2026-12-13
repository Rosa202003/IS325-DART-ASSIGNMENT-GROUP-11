// lib/even_odd_screen.dart

import 'package:material_ui/material_ui.dart'; // Importing Material UI for Flutter
import 'even_odd_logic.dart'; // Import our logic!

class EvenOddScreen extends StatefulWidget {
  const EvenOddScreen({super.key});

  @override
  State<EvenOddScreen> createState() => _EvenOddScreenState();
}

class _EvenOddScreenState extends State<EvenOddScreen> {
  final TextEditingController _controller = TextEditingController();
  String _resultText = "Enter a number to check";
  final List<int> _evenNumbers = EvenOddLogic.getEvenNumbersUpTo100();

  void _handleCheck() {
    // We call our separate logic file here
    final result = EvenOddLogic.checkNumber(_controller.text);
    
    setState(() {
      _resultText = result ?? "Please enter a valid whole number";
    });
  }

  @override
  void dispose() {
    _controller.dispose(); // Always dispose controllers to prevent memory leaks!
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Question 2: Even or Odd')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // INPUT SECTION
            TextField(
              controller: _controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Enter a number',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            
            // BUTTON SECTION
            ElevatedButton(
              onPressed: _handleCheck,
              child: const Text('Check Number'),
            ),
            const SizedBox(height: 16),
            
            // RESULT SECTION
            Text(
              _resultText,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            
            const Divider(height: 32),
            
            // LOOP SECTION (1 to 100)
            const Text(
              "Even numbers from 1 to 100:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Expanded(
              // Using a ListView to scroll through the 50 numbers
              child: ListView.builder(
                itemCount: _evenNumbers.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: const Icon(Icons.circle, size: 12, color: Colors.green),
                    title: Text(_evenNumbers[index].toString()),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}