import 'package:flutter/foundation.dart';

/// ChangeNotifier che ignora notifyListeners() dopo il dispose().
/// Evita errori se una chiamata di rete termina quando la schermata
/// è già stata chiusa.
abstract class BaseViewModel extends ChangeNotifier {
  bool _disposed = false;

  @override
  void notifyListeners() {
    if (!_disposed) super.notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
