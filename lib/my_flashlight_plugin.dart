import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

class FlashlightResult {
  final bool supported;
  final bool isOn;
  final String? message;

  const FlashlightResult({
    required this.supported,
    required this.isOn,
    this.message,
  });
}

class MyFlashlightPlugin {
  static const MethodChannel _channel = MethodChannel('my_flashlight_plugin');

  /// Статичний метод перемикання ліхтарика з обробкою непідтримуваних платформ.
  static Future<FlashlightResult> toggle() async {
    // Graceful Degradation: перевіряємо платформу до виклику нативного коду
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) {
      return const FlashlightResult(
        supported: false,
        isOn: false,
        message: 'Ліхтарик підтримується лише на фізичних Android-пристроях.',
      );
    }

    try {
      final isOn = await _channel.invokeMethod<bool>('toggle') ?? false;
      return FlashlightResult(
        supported: true,
        isOn: isOn,
        message: isOn ? 'Ліхтарик увімкнено 🔦' : 'Ліхтарик вимкнено',
      );
    } on PlatformException catch (e) {
      return FlashlightResult(
        supported: false,
        isOn: false,
        message:
            e.message ?? 'Апаратний ліхтарик недоступний на цьому пристрої.',
      );
    } catch (e) {
      return FlashlightResult(
        supported: false,
        isOn: false,
        message: 'Не вдалося перемкнути ліхтарик: $e',
      );
    }
  }
}
