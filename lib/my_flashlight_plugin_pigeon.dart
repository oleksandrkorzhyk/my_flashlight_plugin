import 'package:flutter/foundation.dart';

import 'my_flashlight_plugin_platform_interface.dart';
import 'src/messages.g.dart';

/// An implementation of [MyFlashlightPluginPlatform] that uses Pigeon, for
/// non-web platforms.
class PigeonMyFlashlightPlugin extends MyFlashlightPluginPlatform {
  /// Creates a new plugin implementation instance.
  PigeonMyFlashlightPlugin({@visibleForTesting MyFlashlightPluginApi? api})
    : _hostApi = api ?? MyFlashlightPluginApi();

  final MyFlashlightPluginApi _hostApi;

  @override
  Future<String?> getPlatformVersion() async {
    return _hostApi.getPlatformVersion();
  }
}
