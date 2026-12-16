import Foundation
import SuperwallKit

extension PSuperwallOptions {
  func toSdkOptions() -> SuperwallOptions {
    let options = SuperwallOptions()
    
    if let paywalls = self.paywalls {
      // Paywalls options
      if let isHapticFeedbackEnabled = paywalls.isHapticFeedbackEnabled {
        options.paywalls.isHapticFeedbackEnabled = isHapticFeedbackEnabled
      }
      
      if let restoreFailed = paywalls.restoreFailed {
        if let title = restoreFailed.title {
          options.paywalls.restoreFailed.title = title
        }
        if let message = restoreFailed.message {
          options.paywalls.restoreFailed.message = message
        }
        if let closeButtonTitle = restoreFailed.closeButtonTitle {
          options.paywalls.restoreFailed.closeButtonTitle = closeButtonTitle
        }
      }
      
      if let shouldShowWebRestorationAlert = paywalls.shouldShowWebRestorationAlert {
        options.paywalls.shouldShowWebRestorationAlert = shouldShowWebRestorationAlert
      }
      
      if let shouldShowPurchaseFailureAlert = paywalls.shouldShowPurchaseFailureAlert {
        options.paywalls.shouldShowPurchaseFailureAlert = shouldShowPurchaseFailureAlert
      }
      
      if let shouldPreload = paywalls.shouldPreload {
        options.paywalls.shouldPreload = shouldPreload
      }
      
      if let automaticallyDismiss = paywalls.automaticallyDismiss {
        options.paywalls.automaticallyDismiss = automaticallyDismiss
      }
      
      if let transactionBackgroundView = paywalls.transactionBackgroundView {
        switch transactionBackgroundView {
        case .spinner:
          options.paywalls.transactionBackgroundView = .spinner
        case .none:
          options.paywalls.transactionBackgroundView = .none
        }
      }
      
      if let overrideProductsByName = paywalls.overrideProductsByName {
        options.paywalls.overrideProductsByName = overrideProductsByName
      }
      
      if let shouldShowWebPurchaseConfirmationAlert = paywalls.shouldShowWebPurchaseConfirmationAlert {
        options.paywalls.shouldShowWebPurchaseConfirmationAlert = shouldShowWebPurchaseConfirmationAlert
      }

      if let notificationPermissionsDenied = paywalls.notificationPermissionsDenied {
        // Fields left out keep the SDK's default text.
        let sdkNotificationPermissionsDenied = PaywallOptions.NotificationPermissionsDenied()
        if let title = notificationPermissionsDenied.title {
          sdkNotificationPermissionsDenied.title = title
        }
        if let message = notificationPermissionsDenied.message {
          sdkNotificationPermissionsDenied.message = message
        }
        if let actionButtonTitle = notificationPermissionsDenied.actionButtonTitle {
          sdkNotificationPermissionsDenied.actionButtonTitle = actionButtonTitle
        }
        if let closeButtonTitle = notificationPermissionsDenied.closeButtonTitle {
          sdkNotificationPermissionsDenied.closeButtonTitle = closeButtonTitle
        }
        options.paywalls.notificationPermissionsDenied = sdkNotificationPermissionsDenied
      }
    }
    
    if let enableExperimentalDeviceVariables = self.enableExperimentalDeviceVariables {
      options.enableExperimentalDeviceVariables = enableExperimentalDeviceVariables
    }
    
    if let env = self.networkEnvironment {
      switch env {
      case .release:
        options.networkEnvironment = .release
      case .releaseCandidate:
        options.networkEnvironment = .releaseCandidate
      case .developer:
        options.networkEnvironment = .developer
      }
    }
    
    if let eventTrackingBehavior = self.eventTrackingBehavior {
      options.eventTrackingBehavior = eventTrackingBehavior.toSdk()
      // The deprecated flag's setter turns `true` into `.all`, which would undo
      // the behavior set above, and `true` is also the flag's default. So only
      // `false` is applied on top: it lowers `.all` to `.superwallOnly` and
      // leaves `.none` alone.
      if self.isExternalDataCollectionEnabled == false {
        options.isExternalDataCollectionEnabled = false
      }
    } else if let isExternalDataCollectionEnabled = self.isExternalDataCollectionEnabled {
      options.isExternalDataCollectionEnabled = isExternalDataCollectionEnabled
    }

    // Only assign when set: the SDK picks its default from the Info.plist and OS version.
    if let storeKitVersion = self.storeKitVersion {
      switch storeKitVersion {
      case .storeKit1:
        options.storeKitVersion = .storeKit1
      case .storeKit2:
        options.storeKitVersion = .storeKit2
      }
    }
    
    options.localeIdentifier = self.localeIdentifier

    if let localResources = self.localResources {
      var sdkLocalResources: [String: AssetResource] = [:]
      for (resourceId, location) in localResources {
        // A value is either a `file://` URL or a bare file path.
        if location.hasPrefix("file://") {
          // `URL(string:)` fails for unescaped characters such as spaces.
          sdkLocalResources[resourceId] = URL(string: location)
            ?? URL(fileURLWithPath: String(location.dropFirst("file://".count)))
        } else {
          sdkLocalResources[resourceId] = URL(fileURLWithPath: location)
        }
      }
      options.localResources = sdkLocalResources
    }
    
    if let isGameControllerEnabled = self.isGameControllerEnabled {
      options.isGameControllerEnabled = isGameControllerEnabled
    }
    
    if let testModeBehavior = self.testModeBehavior {
      switch testModeBehavior {
      case .automatic:
        options.testModeBehavior = .automatic
      case .whenEnabledForUser:
        options.testModeBehavior = .whenEnabledForUser
      case .never:
        options.testModeBehavior = .never
      case .always:
        options.testModeBehavior = .always
      }
    }

    if let shouldObservePurchases = self.shouldObservePurchases {
      options.shouldObservePurchases = shouldObservePurchases
    }

    if let shouldBypassAppTransactionCheck = self.shouldBypassAppTransactionCheck {
      options.shouldBypassAppTransactionCheck = shouldBypassAppTransactionCheck
    }

    if let maxConfigRetryCount = self.maxConfigRetryCount {
      options.maxConfigRetryCount = Int(maxConfigRetryCount)
    }

    #if SWIFT_PACKAGE
    // Added in SuperwallKit 4.19.2, which is only available through Swift Package Manager.
    if let enableUserIdSeed = self.enableUserIdSeed {
      options.enableUserIdSeed = enableUserIdSeed
    }
    #endif

    if let customerCenter = self.customerCenter {
      options.customerCenter = customerCenter.toSdk()
    }

    // Only assign when set: assigning any value, even the default, stops the SDK
    // from falling back to a consent banner's stored answer.
    if let adConsent = self.adConsent {
      options.adConsent = adConsent.toSdk()
    }

    if let logging = self.logging {
      if let level = logging.level {
        switch level {
        case .debug:
          options.logging.level = .debug
        case .info:
          options.logging.level = .info
        case .warn:
          options.logging.level = .warn
        case .error:
          options.logging.level = .error
        case .none:
          options.logging.level = .none
        }
      }
      
      if let scopes = logging.scopes {
        var sdkScopes = Set<LogScope>()
        for scope in scopes {
          switch scope {
          case .localizationManager:
            sdkScopes.insert(.localizationManager)
          case .bounceButton:
            sdkScopes.insert(.bounceButton)
          case .coreData:
            sdkScopes.insert(.coreData)
          case .configManager:
            sdkScopes.insert(.configManager)
          case .identityManager:
            sdkScopes.insert(.identityManager)
          case .debugManager:
            sdkScopes.insert(.debugManager)
          case .debugViewController:
            sdkScopes.insert(.debugViewController)
          case .localizationViewController:
            sdkScopes.insert(.localizationViewController)
          case .gameControllerManager:
            sdkScopes.insert(.gameControllerManager)
          case .device:
            sdkScopes.insert(.device)
          case .network:
            sdkScopes.insert(.network)
          case .paywallEvents:
            sdkScopes.insert(.paywallEvents)
          case .productsManager:
            sdkScopes.insert(.productsManager)
          case .storeKitManager:
            sdkScopes.insert(.storeKitManager)
          case .placements:
            sdkScopes.insert(.placements)
          case .receipts:
            sdkScopes.insert(.receipts)
          case .superwallCore:
            sdkScopes.insert(.superwallCore)
          case .paywallPresentation:
            sdkScopes.insert(.paywallPresentation)
          case .transactions:
            sdkScopes.insert(.transactions)
          case .paywallViewController:
            sdkScopes.insert(.paywallViewController)
          case .cache:
            sdkScopes.insert(.cache)
          case .analytics:
            sdkScopes.insert(.analytics)
          case .webEntitlements:
            sdkScopes.insert(.webEntitlements)
          case .grantedEntitlements:
            sdkScopes.insert(.grantedEntitlements)
          case .customerCenter:
            sdkScopes.insert(.customerCenter)
          case .customerInfo, .jsEvaluator, .paywallTransactions, .nativePurchaseController, .deepLinks, .billing:
            // Android only.
            break
          case .all:
            sdkScopes.insert(.all)
          }
        }
        options.logging.scopes = sdkScopes
      }
    }
    
    return options
  }
}
