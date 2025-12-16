import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
 
  double fahrenheit = 68.0;
  
  double get celsius => (fahrenheit - 32) * 5 / 9;

  final fahrenheitController = TextEditingController();
  final celsiusController = TextEditingController();

  @override
  void dispose() {
    fahrenheitController.dispose();
    celsiusController.dispose();
    super.dispose();
  }
  
  void display() {
    
      String parsedValue;
      double fahrenheit = double.parse(parsedValue = fahrenheitController.text.trim());
      double celsius = (fahrenheit - 32) * 5 / 9; 
      celsiusController.value = TextEditingValue(text: celsius.toString());
  }

  @override
  Widget build(BuildContext context) {
  
    return Scaffold(
      appBar: AppBar(
        
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
       
        title: Text(widget.title),
      ),
      body: Center(
        
        child: Column(
          
          mainAxisAlignment: .center,
          children: [
            const Text('Convert temperatures'),
            TextField(
              controller: fahrenheitController,
              decoration: InputDecoration(
              labelText: 'Fahrenheit',
             ),
             keyboardType: TextInputType.number,
            ),
            
            TextField(
              controller: celsiusController,
              readOnly: true,
              decoration: InputDecoration(
              labelText: 'Celsius',
             ),
             keyboardType: TextInputType.number,
            ),
             ElevatedButton(
              onPressed: display,
              child: const Text('Convert'),
            ),
          ],
        ),
      ),
    );
  }
}
