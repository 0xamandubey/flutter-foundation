import 'package:material_ui/material_ui.dart';

// main() is the starting point of every Dart and Flutter app.
void main() {
  runApp(const MyApp());
}

// MyApp sets up the overall app and chooses the first screen to show.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      // Hides the "DEBUG" ribbon in the top-right corner.
      debugShowCheckedModeBanner: false,
      home: ButtonDemoScreen(),
    );
  }
}

// StatefulWidget is used when the screen needs to update after user actions.
class ButtonDemoScreen extends StatefulWidget {
  const ButtonDemoScreen({super.key});

  @override
  State<ButtonDemoScreen> createState() => _ButtonDemoScreenState();
}

class _ButtonDemoScreenState extends State<ButtonDemoScreen> {
  // Holds the text shown below the buttons. Starts empty until a tap happens.
  String _message = '';

  // Called when either button is tapped.
  void _onButtonPressed() {
    // setState() tells Flutter to redraw the screen with the new _message.
    setState(() {
      _message = 'Button works yehhhh';
    });
  }

  @override
  Widget build(BuildContext context) {
    // Scaffold provides a clean, plain screen background.
    return Scaffold(
      body: Center(
        // Column arranges its children vertically, one below the next.
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: _onButtonPressed,
              child: const Text('Button 1'),
            ),
            // SizedBox adds empty space between widgets.
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _onButtonPressed,
              child: const Text('Button 2'),
            ),
            const SizedBox(height: 24),
            // Shows "Button works" once either button has been tapped.
            Text(
              _message,
              style: const TextStyle(fontSize: 20),
            ),
          ],
        ),
      ),
    );
  }
}
