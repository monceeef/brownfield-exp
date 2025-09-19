//
//  AppDelegate.swift
//  testA
//
//  Created by Moncif on 19/09/2025.
//

import UIKit
import TestXReact

@main
class AppDelegate: UIResponder, UIApplicationDelegate {
    var window: UIWindow?


    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
               ReactNativeBrownfield.shared.bundle = ReactNativeBundle
               ReactNativeBrownfield.shared.startReactNative(onBundleLoaded: {
                   print("React Native bundle loaded")
               }, launchOptions: launchOptions)

               // Add `window` property required by React Native
               window = UIWindow(frame: UIScreen.main.bounds)

               // Create VC that calls your module by name
               let reactNativeVC = ReactNativeViewController(moduleName: "TestX")

               // Display the view as full window or anyhow you need
               window?.rootViewController = reactNativeVC
               window?.makeKeyAndVisible()
        return true
    }

    // MARK: UISceneSession Lifecycle

    func application(_ application: UIApplication, configurationForConnecting connectingSceneSession: UISceneSession, options: UIScene.ConnectionOptions) -> UISceneConfiguration {
        // Called when a new scene session is being created.
        // Use this method to select a configuration to create the new scene with.
        return UISceneConfiguration(name: "Default Configuration", sessionRole: connectingSceneSession.role)
    }

    func application(_ application: UIApplication, didDiscardSceneSessions sceneSessions: Set<UISceneSession>) {
        // Called when the user discards a scene session.
        // If any sessions were discarded while the application was not running, this will be called shortly after application:didFinishLaunchingWithOptions.
        // Use this method to release any resources that were specific to the discarded scenes, as they will not return.
    }


}

