import Flutter
import GoogleMaps
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    // Diisi dari ios/Flutter/Secrets.xcconfig lewat Info.plist.
    let mapsKey = Bundle.main.object(forInfoDictionaryKey: "GMSApiKey") as? String ?? ""
    if mapsKey.isEmpty {
      NSLog("GOOGLE_MAPS_API_KEY belum diset di ios/Flutter/Secrets.xcconfig - peta akan kosong.")
    }
    // SDK Maps melempar exception bila peta dibuka sebelum key diberikan.
    GMSServices.provideAPIKey(mapsKey.isEmpty ? "MISSING_KEY" : mapsKey)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
  }
}
