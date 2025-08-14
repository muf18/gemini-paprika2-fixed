
// Rewritten main.dart — removes broken generated imports and uses a small stub API.
import 'package:flutter/material.dart';
import 'package:flutter_app/src/rust/api.dart';
import 'package:flutter_app/widgets/chart_widget.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Crypto Chart (Stubbed)',
      theme: ThemeData.dark(useMaterial3: true),
      home: const ChartScreen(),
    );
  }
}

class ChartScreen extends StatefulWidget {
  const ChartScreen({super.key});

  @override
  State<ChartScreen> createState() => _ChartScreenState();
}

class _ChartScreenState extends State<ChartScreen> {
  final _api = Api.instance;
  final _symbolCtrl = TextEditingController(text: 'BTC');
  Stream<String>? _priceStream;
  String? _greeting;
  String? _latestTick;
  bool _persistCsv = false;

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    final greet = await _api.greet(name: 'Trader');
    setState(() => _greeting = greet);
    _subscribe();
  }

  void _subscribe() {
    setState(() {
      _priceStream = _api.subscribeToPriceUpdates(symbol: _symbolCtrl.text.trim());
    });
  }

  Future<void> _toggleCsv(bool v) async {
    setState(() => _persistCsv = v);
    await _api.toggleCsvPersistence(enabled: v);
  }

  @override
  void dispose() {
    _symbolCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Crypto Chart'),
        actions: [
          Row(
            children: [
              const Text('CSV'),
              Switch(value: _persistCsv, onChanged: _toggleCsv),
              const SizedBox(width: 12),
            ],
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (_greeting != null)
              Text(_greeting!, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _symbolCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Symbol (e.g., BTC)',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _subscribe(),
                  ),
                ),
                const SizedBox(width: 12),
                FilledButton(onPressed: _subscribe, child: const Text('Subscribe')),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: StreamBuilder<String>(
                stream: _priceStream,
                builder: (context, snapshot) {
                  if (snapshot.hasData) {
                    _latestTick = snapshot.data;
                    return ChartWidget(data: snapshot.data!);
                  }
                  if (snapshot.hasError) {
                    return Center(child: Text('Error: ${snapshot.error}'));
                  }
                  return const Center(child: CircularProgressIndicator());
                },
              ),
            ),
            const SizedBox(height: 12),
            Text('Latest: ${_latestTick ?? '-'}'),
          ],
        ),
      ),
    );
  }
}
