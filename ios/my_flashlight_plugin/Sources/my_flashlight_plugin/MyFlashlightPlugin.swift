import Flutter
import UIKit

public class MyFlashlightPlugin: NSObject, FlutterPlugin, MyFlashlightPluginApi {
  public static func register(with registrar: FlutterPluginRegistrar) {
    let instance = MyFlashlightPlugin()
    MyFlashlightPluginApiSetup.setUp(binaryMessenger: registrar.messenger(), api: instance)
  }

  public func getPlatformVersion() throws -> String {
    return "iOS " + UIDevice.current.systemVersion
  }
}
