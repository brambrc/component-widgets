import 'package:flutter/material.dart';

// Entry point of Flutter app
void main() {
  runApp(const MyApp());
}

/// STATELESS WIDGET EXAMPLE
/// Stateless widgets are immutable - they don't change over time
/// Perfect for static UI elements
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Widget Examples',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const WidgetExamplesPage(),
    );
  }
}

/// STATEFUL WIDGET EXAMPLE
/// Stateful widgets can change over time and maintain state
/// Perfect for interactive UI elements
class WidgetExamplesPage extends StatefulWidget {
  const WidgetExamplesPage({super.key});

  @override
  State<WidgetExamplesPage> createState() => _WidgetExamplesPageState();
}

/// STATE CLASS - Holds mutable state for StatefulWidget
/// When state changes, call setState() to rebuild widget
class _WidgetExamplesPageState extends State<WidgetExamplesPage> {
  // State variables that can change
  int _counter = 0;
  bool _switchValue = false;
  String _textFieldValue = '';
  final TextEditingController _textController = TextEditingController();

  // Method to increment counter (shows state change)
  void _incrementCounter() {
    setState(() => _counter++);
  }

  // Method to toggle switch
  void _toggleSwitch(bool value) {
    setState(() => _switchValue = value);
  }

  // Method to handle text changes
  void _onTextChanged(String value) {
    setState(() => _textFieldValue = value);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Widget Examples'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // SECTION 1: BASIC WIDGETS
            _buildSectionTitle('1. BASIC WIDGETS'),
            _buildBasicWidgetsCard(),
            
            const SizedBox(height: 16),
            
            // SECTION 2: LAYOUT WIDGETS  
            _buildSectionTitle('2. LAYOUT WIDGETS'),
            _buildLayoutWidgetsCard(),
            
            const SizedBox(height: 16),
            
            // SECTION 3: INTERACTIVE WIDGETS
            _buildSectionTitle('3. INTERACTIVE WIDGETS'),
            _buildInteractiveWidgetsCard(),
            
            const SizedBox(height: 16),
            
            // SECTION 4: WIDGET HIERARCHY
            _buildSectionTitle('4. WIDGET HIERARCHY'),
            _buildHierarchyCard(),
          ],
        ),
      ),
    );
  }

  /// Helper method to create section titles
  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue),
    );
  }

  /// BASIC WIDGETS: Text, Container, Row, Column
  Widget _buildBasicWidgetsCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // TEXT WIDGET - displays text
            const Text('Text Widget:', style: TextStyle(fontWeight: FontWeight.bold)),
            const Text('This is a text widget with custom styling', 
                      style: TextStyle(color: Colors.grey, fontSize: 14)),
            
            const SizedBox(height: 12),
            
            // CONTAINER WIDGET - box with decoration, padding, margins
            const Text('Container Widget:', style: TextStyle(fontWeight: FontWeight.bold)),
            Container(
              width: double.infinity,
              height: 60,
              decoration: BoxDecoration(
                color: Colors.blue.shade100,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.blue),
              ),
              child: const Center(child: Text('Container with decoration')),
            ),
            
            const SizedBox(height: 12),
            
            // ROW WIDGET - horizontal layout
            const Text('Row Widget (Horizontal):', style: TextStyle(fontWeight: FontWeight.bold)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(width: 60, height: 40, color: Colors.red.shade200, 
                          child: const Center(child: Text('1'))),
                Container(width: 60, height: 40, color: Colors.green.shade200, 
                          child: const Center(child: Text('2'))),
                Container(width: 60, height: 40, color: Colors.yellow.shade200, 
                          child: const Center(child: Text('3'))),
              ],
            ),
            
            const SizedBox(height: 12),
            
            // COLUMN WIDGET - vertical layout
            const Text('Column Widget (Vertical):', style: TextStyle(fontWeight: FontWeight.bold)),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(width: 150, height: 30, color: Colors.purple.shade200, 
                          child: const Center(child: Text('Item A'))),
                const SizedBox(height: 4),
                Container(width: 200, height: 30, color: Colors.orange.shade200, 
                          child: const Center(child: Text('Item B'))),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// LAYOUT WIDGETS: Center, Padding, Stack, Expanded
  Widget _buildLayoutWidgetsCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // CENTER WIDGET - centers its child
            const Text('Center Widget:', style: TextStyle(fontWeight: FontWeight.bold)),
            Container(
              width: double.infinity,
              height: 60,
              color: Colors.grey.shade100,
              child: const Center(child: Text('I am centered!')),
            ),
            
            const SizedBox(height: 12),
            
            // PADDING WIDGET - adds space around child
            const Text('Padding Widget:', style: TextStyle(fontWeight: FontWeight.bold)),
            Container(
              color: Colors.grey.shade100,
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Container(
                  color: Colors.blue.shade200,
                  child: const Padding(
                    padding: EdgeInsets.all(12.0),
                    child: Text('Text with padding'),
                  ),
                ),
              ),
            ),
            
            const SizedBox(height: 12),
            
            // STACK WIDGET - overlays children
            const Text('Stack Widget (Overlapping):', style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(
              height: 80,
              child: Stack(
                children: [
                  Container(width: 150, height: 60, color: Colors.red.shade300),
                  Positioned(
                    top: 20, left: 30,
                    child: Container(width: 120, height: 50, color: Colors.green.shade300),
                  ),
                  Positioned(
                    top: 30, left: 60,
                    child: Container(
                      width: 80, height: 40, color: Colors.blue.shade300,
                      child: const Center(child: Text('Top', style: TextStyle(color: Colors.white))),
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 12),
            
            // EXPANDED WIDGET - takes remaining space
            const Text('Expanded Widget:', style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(
              height: 40,
              child: Row(
                children: [
                  Container(width: 60, color: Colors.red.shade200, 
                            child: const Center(child: Text('Fixed'))),
                  Expanded(
                    child: Container(color: Colors.green.shade200, 
                                   child: const Center(child: Text('Expanded'))),
                  ),
                  Container(width: 60, color: Colors.blue.shade200, 
                            child: const Center(child: Text('Fixed'))),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// INTERACTIVE WIDGETS: Buttons, Switch, TextField
  Widget _buildInteractiveWidgetsCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // BUTTON WIDGETS - respond to taps
            const Text('Button Widgets:', style: TextStyle(fontWeight: FontWeight.bold)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(onPressed: _incrementCounter, child: const Text('Elevated')),
                TextButton(onPressed: _incrementCounter, child: const Text('Text')),
                OutlinedButton(onPressed: _incrementCounter, child: const Text('Outlined')),
              ],
            ),
            Text('Buttons pressed: $_counter times', 
                 style: const TextStyle(fontWeight: FontWeight.bold)),
            
            const SizedBox(height: 12),
            
            // SWITCH WIDGET - toggle control
            const Text('Switch Widget:', style: TextStyle(fontWeight: FontWeight.bold)),
            Row(
              children: [
                Switch(value: _switchValue, onChanged: _toggleSwitch),
                Text('Switch is: ${_switchValue ? "ON" : "OFF"}'),
              ],
            ),
            
            const SizedBox(height: 12),
            
            // TEXTFIELD WIDGET - text input
            const Text('TextField Widget:', style: TextStyle(fontWeight: FontWeight.bold)),
            TextField(
              controller: _textController,
              onChanged: _onTextChanged,
              decoration: const InputDecoration(
                labelText: 'Enter text',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.edit),
              ),
            ),
            if (_textFieldValue.isNotEmpty)
              Text('You typed: $_textFieldValue', style: const TextStyle(fontStyle: FontStyle.italic)),
          ],
        ),
      ),
    );
  }

  /// WIDGET HIERARCHY demonstration
  Widget _buildHierarchyCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Widget Hierarchy:', style: TextStyle(fontWeight: FontWeight.bold)),
            const Text('Shows how widgets nest inside each other:'),
            const SizedBox(height: 8),
            
            // Visual hierarchy demonstration
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.red.shade100,
                border: Border.all(color: Colors.red, width: 2),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Level 1: Container (Red)', style: TextStyle(fontWeight: FontWeight.bold)),
                  Container(
                    width: double.infinity,
                    margin: const EdgeInsets.only(top: 8),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.green.shade100,
                      border: Border.all(color: Colors.green, width: 2),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Level 2: Container (Green)', style: TextStyle(fontWeight: FontWeight.bold)),
                        Container(
                          width: double.infinity,
                          margin: const EdgeInsets.only(top: 8),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.blue.shade100,
                            border: Border.all(color: Colors.blue, width: 2),
                          ),
                          child: const Text('Level 3: Container (Blue)\n• Widgets contain other widgets\n• Parent controls child layout'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 12),
            const Text('Key Concepts:', style: TextStyle(fontWeight: FontWeight.bold)),
            const Text(
              '• Stateless: Immutable widgets (MyApp)\n'
              '• Stateful: Can change over time (WidgetExamplesPage)\n'
              '• setState(): Triggers rebuild when state changes\n'
              '• Widget Tree: Hierarchical structure',
              style: TextStyle(fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }
}
