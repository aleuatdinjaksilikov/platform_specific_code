import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {

    let controller : FlutterViewController = window?.rootViewController as! FlutterViewController
    let batteryChannel = FlutterMethodChannel(name: "uz.aleuatdinjaksilikov.app/battery",
                                                  binaryMessenger: controller.binaryMessenger)
    let eventChannel = FlutterEventChannel(name: "timeHandlerEvent",binaryMessenger: controller.binaryMessenger)
    eventChannel.setMethodCallHandler(TimeHandler())

    batteryChannel.setMethodCallHandler({
      [weak self] (call: FlutterMethodCall, result: FlutterResult) -> Void in

      guard call.method == "getBatteryLevel" else {
        result(FlutterMethodNotImplemented)
        return
      }
      self?.receiveBatteryLevel(result: result)
    })


    GeneratedPluginRegistrant.register(with: self)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  private func receiveBatteryLevel(result: FlutterResult) {
    let device = UIDevice.current
    device.isBatteryMonitoringEnabled = true
    if device.batteryState == UIDevice.BatteryState.unknown {
      result(FlutterError(code: "UNAVAILABLE",
                          message: "Battery level not available.",
                          details: nil))
    } else {
      result(Int(device.batteryLevel * 100))
    }
  }

  class TimeHandler: NSObject, FlutterStreamHandler {
          var timer = Timer()
          private var eventSink: FlutterEventSink?

          func onListen(withArguments arguments: Any?, eventSink: @escaping FlutterEventSink) -> FlutterError? {
              print("onListen......")
              self.eventSink = eventSink

              self.timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true, block: { _ in
                  let dateFormat = DateFormatter()
                      dateFormat.dateFormat = "HH:mm:ss"
                      let time = dateFormat.string(from: Date())
                      eventSink(time)
              })


              return nil
          }

          func onCancel(withArguments arguments: Any?) -> FlutterError? {
              eventSink = nil
              return nil
          }
      }


}
