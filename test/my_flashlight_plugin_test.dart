import 'package:flutter_test/flutter_test.dart';
import 'package:my_flashlight_plugin/my_flashlight_plugin.dart';
import 'package:my_flashlight_plugin/my_flashlight_plugin_pigeon.dart';
import 'package:my_flashlight_plugin/my_flashlight_plugin_platform_interface.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockMyFlashlightPluginPlatform
    with MockPlatformInterfaceMixin
    implements MyFlashlightPluginPlatform {
  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final initialPlatform = MyFlashlightPluginPlatform.instance;

  test('PigeonMyFlashlightPlugin is the default instance', () {
    expect(initialPlatform, isInstanceOf<PigeonMyFlashlightPlugin>());
  });

  test('getPlatformVersion', () async {
    MyFlashlightPlugin myFlashlightPlugin = MyFlashlightPlugin();
    MockMyFlashlightPluginPlatform fakePlatform =
        MockMyFlashlightPluginPlatform();
    MyFlashlightPluginPlatform.instance = fakePlatform;

    expect(await myFlashlightPlugin.getPlatformVersion(), '42');
  });
}
