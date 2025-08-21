
import UIKit
import Flutter
import Firebase
import flutter_downloader
import GoogleMobileAds


@main
@objc class AppDelegate: FlutterAppDelegate {

    override func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        FirebaseApp.configure()
        GADMobileAds.sharedInstance().start(completionHandler: nil)
        Analytics.logEvent(AnalyticsEventAppOpen, parameters: nil)

        if #available(iOS 10.0, *) {
            UNUserNotificationCenter.current().delegate = self as? UNUserNotificationCenterDelegate
        }

        FlutterDownloaderPlugin.setPluginRegistrantCallback { registry in
            if !registry.hasPlugin("FlutterDownloaderPlugin") {
                FlutterDownloaderPlugin.register(with: registry.registrar(forPlugin: "FlutterDownloaderPlugin")!)
            }
        }

        GeneratedPluginRegistrant.register(with: self)
        return super.application(application, didFinishLaunchingWithOptions: launchOptions)
    }

    // Move the following functions outside of didFinishLaunchingWithOptions
    override func application(
        _ application: UIApplication,
        didReceiveRemoteNotification userInfo: [AnyHashable: Any],
        fetchCompletionHandler completionHandler: @escaping (UIBackgroundFetchResult) -> Void
    ) {
        // Handle FCM message when the app is in the foreground
        Messaging.messaging().appDidReceiveMessage(userInfo)
        completionHandler(UIBackgroundFetchResult.newData)
    }

    override func userNotificationCenter(
        _ center: UNUserNotificationCenter,
        willPresent notification: UNNotification,
        withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void
    ) {
        // Handle FCM message when the app is in the foreground on iOS 10 and later
        completionHandler([.alert, .badge, .sound])
    }
    
    override func applicationDidBecomeActive(_ application: UIApplication) {
        Analytics.logEvent(AnalyticsEventAppOpen, parameters: nil)
    }

    override func applicationDidEnterBackground(_ application: UIApplication) {
        Analytics.logEvent("app_background", parameters: nil)
    }
}
