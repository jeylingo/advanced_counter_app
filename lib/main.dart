import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Advanced Counter App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: CounterWidget(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class CounterWidget extends StatefulWidget {
  @override
  _CounterWidgetState createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  int _counter = 0;
  int _maxLimit = 100;
  int _customIncrement = 1;
  List<int> _history = [];

  final TextEditingController _controller = TextEditingController();

  Color getCounterColor() {
    if (_counter == 0) {
      return Colors.red;
    } else if (_counter > 50) {
      return Colors.green;
    } else {
      return Colors.blue;
    }
  }

  void _incrementCounter() {
    if (_counter + _customIncrement <= _maxLimit) {
      setState(() {
        _history.add(_counter);
        _counter += _customIncrement;
      });
      _checkTarget();
    } else {
      _showMessage("Maximum limit reached!");
    }
  }

  void _decrementCounter() {
    if (_counter - _customIncrement >= 0) {
      setState(() {
        _history.add(_counter);
        _counter -= _customIncrement;
      });
    }
  }

  void _resetCounter() {
    setState(() {
      _history.add(_counter);
      _counter = 0;
    });
  }

  void _undo() {
    if (_history.isNotEmpty) {
      setState(() {
        _counter = _history.removeLast();
      });
    }
  }

  void _checkTarget() {
    if (_counter == 50 || _counter == 100) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text("Congratulations!"),
          content: Text("You reached $_counter!"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("OK"),
            ),
          ],
        ),
      );
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  void _setCustomIncrement(String value) {
    int? parsed = int.tryParse(value);
    if (parsed != null && parsed > 0) {
      setState(() {
        _customIncrement = parsed;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Advanced Counter')),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            SizedBox(height: 20),

            Container(
              padding: EdgeInsets.all(20),
              color: getCounterColor(),
              child: Text(
                '$_counter',
                style: TextStyle(fontSize: 50, color: Colors.white),
              ),
            ),

            SizedBox(height: 20),

            Slider(
              min: 0,
              max: _maxLimit.toDouble(),
              value: _counter.toDouble(),
              onChanged: (double value) {
                setState(() {
                  _history.add(_counter);
                  _counter = value.toInt();
                });
              },
            ),

            Padding(
              padding: EdgeInsets.all(16),
              child: TextField(
                controller: _controller,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Enter custom increment value",
                  border: OutlineInputBorder(),
                ),
                onSubmitted: _setCustomIncrement,
              ),
            ),

            Wrap(
              spacing: 10,
              children: [
                ElevatedButton(
                  onPressed: _incrementCounter,
                  child: Text("Increment"),
                ),
                ElevatedButton(
                  onPressed: _decrementCounter,
                  child: Text("Decrement"),
                ),
                ElevatedButton(
                  onPressed: _resetCounter,
                  child: Text("Reset"),
                ),
                ElevatedButton(
                  onPressed: _undo,
                  child: Text("Undo"),
                ),
              ],
            ),

            SizedBox(height: 20),

            Text("History:", style: TextStyle(fontSize: 18)),

            Container(
              height: 150,
              child: ListView.builder(
                itemCount: _history.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text("Value: ${_history[index]}"),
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