
// Minimal stub for the Rust <-> Dart bridge used by the app.
// This avoids codegen and keeps 'flutter analyze' happy.
library rust_api_stub;

class Api {
  Api._();
  static final Api instance = Api._();

  /// Pretend to greet from Rust.
  Future<String> greet({required String name}) async {
    return "Hello, $name! (stubbed)";
  }

  /// Simulated price stream: emits a string every 500ms.
  Stream<String> subscribeToPriceUpdates({required String symbol}) async* {
    var i = 0;
    while (true) {
      await Future<void>.delayed(const Duration(milliseconds: 500));
      i++;
      yield "Tick #$i · $symbol/USD ${(10000 + (i % 100) * 3.14).toStringAsFixed(2)}";
    }
  }

  /// No-op on the stub.
  Future<void> toggleCsvPersistence({required bool enabled}) async {}
}
