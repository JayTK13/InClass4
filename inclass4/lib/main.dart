import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Application name
      title: 'Stateful Widget',
      theme: ThemeData(primarySwatch: Colors.blue),
      // A widget that will be started on the application startup
      home: CounterWidget(),
    );
  }
}

class CounterWidget extends StatefulWidget {
  @override
  _CounterWidgetState createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  // sets initial value
  int _counter = 0;

  int _incrementValue = 1;

  final int _maxCounter = 100;

  final int _targetValue = 67;
  bool _targetReached = false;

  // text controller
  final TextEditingController _incrementController = TextEditingController(
    text: '1',
  );

  // history list
  List<int> _history = [];

  // save history
  void _saveHistory() {
    _history.add(_counter);
  }

  // check target reached
  void _checkTargetReached() {
    if (_counter == _targetValue && !_targetReached) {
      _targetReached = true;

      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('ALERT'),
          content: Text('You reached $_targetValue'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
          ],
        ),
      );
    }

    if (_counter < _targetValue) {
      _targetReached = false;
    }
  }

  Color _getCounterColor() {
    if (_counter == 0) {
      return Colors.red;
    } else if (_counter > 50) {
      return Colors.green;
    }
    return Colors.blue;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Stateful Widget')),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Container(
              color: _getCounterColor(),
              padding: const EdgeInsets.all(20),
              child: Text(
                // displays the current number
                '$_counter',
                style: const TextStyle(fontSize: 50.0, color: Colors.white),
              ),
            ),
          ),

          if (_counter >= _maxCounter)
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: Text(
                'Maximum interger reached',
                style: TextStyle(color: Colors.red),
              ),
            ),

          Slider(
            min: 0,
            max: _maxCounter.toDouble(),
            value: _counter.toDouble(),
            onChanged: (double value) {
              setState(() {
                _saveHistory();
                _counter = value.toInt();
                _checkTargetReached();
              });
            },
            activeColor: Colors.blue,
            inactiveColor: Colors.red,
          ),

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _incrementController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Custom Increment Value',
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                int? parsedValue = int.tryParse(value);
                if (parsedValue != null) {
                  _incrementValue = parsedValue;
                }
              },
            ),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () {
                  if (_counter > 0) {
                    setState(() {
                      _saveHistory();
                      _counter = (_counter - _incrementValue).clamp(
                        0,
                        _maxCounter,
                      );
                      _checkTargetReached();
                    });
                  }
                },
                child: const Text('Decrement'),
              ),
              const SizedBox(width: 10),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    _saveHistory();
                    _counter = (_counter + _incrementValue).clamp(
                      0,
                      _maxCounter,
                    );
                    _checkTargetReached();
                  });
                },
                child: const Text('Increment'),
              ),
              const SizedBox(width: 10),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    _saveHistory();
                    _counter = 0;
                    _checkTargetReached();
                  });
                },
                child: const Text('Reset'),
              ),
              const SizedBox(width: 10),
              ElevatedButton(
                onPressed: _history.isNotEmpty
                    ? () {
                        setState(() {
                          _counter = _history.removeLast();
                          _checkTargetReached();
                        });
                      }
                    : null,
                child: const Text('Undo'),
              ),
            ],
          ),

          const SizedBox(height: 15),

          const Text(
            'Counter History',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: _history.length,
              itemBuilder: (context, index) {
                return ListTile(title: Text(_history[index].toString()));
              },
            ),
          ),
        ],
      ),
    );
  }
}
