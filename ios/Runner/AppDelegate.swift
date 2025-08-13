import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    GeneratedPluginRegistrant.register(with: self)
    CommentsService.register(with: self.registrar(forPlugin: "CommentsService")!)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
