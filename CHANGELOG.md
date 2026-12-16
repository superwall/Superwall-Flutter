# CHANGELOG

The changelog for `Superwall`. Also see the [releases](https://github.com/superwall/Superwall-Flutter/releases) on GitHub.

## 2.11.0

### Enhancements
- Updates iOS SDK to 4.20.1 [View iOS SDK release notes](https://github.com/superwall/Superwall-iOS/releases/tag/4.20.1).
- iOS: `Superwall.shared.setPushToken()`, `optOutOfNotifications()` and `optInToNotifications()`, previously Android only, now work on iOS, so Superwall can send push notifications to the device. On iOS, pass the APNs device token as a hex string, such as the one `FirebaseMessaging.instance.getAPNSToken()` returns, rather than the FCM token. The SDK doesn't ask for notification permission or register for remote notifications itself. They need Swift Package Manager, and do nothing in CocoaPods builds. `handleNotificationOpen()` still does nothing on iOS; to count opens there, call `Superwall.handleNotificationResponse(_:)` from your app's native `userNotificationCenter(_:didReceive:)`.
- iOS: adds the `EventType.experimentAssignments` event, sent to `SuperwallDelegate.handleSuperwallEvent` when the user's variant for each experiment is chosen. Its `params` list the assignments as a JSON string in `assignments`, with `assignment_count` and, when known, `app_transaction_id`, `app_install_date` and `first_seen_date`. It needs Swift Package Manager. If you `switch` over `EventType` without a `default`, add a case for it.

## 2.10.0

### Enhancements
- Updates Android SDK to 2.12.0 [View Android SDK release notes](https://github.com/superwall/Superwall-Android/releases/tag/2.12.0).
- Updates iOS SDK to 4.20.0 when the plugin is built with Swift Package Manager [View iOS SDK release notes](https://github.com/superwall/Superwall-iOS/releases/tag/4.20.0). CocoaPods builds stay on 4.18.3, because SuperwallKit 4.19 and later aren't published to CocoaPods. The new iOS APIs below do nothing there.
- Android: `PaywallPresentationHandler.onWillDismiss`, previously iOS only, is now called with the `PaywallInfo` and `PaywallResult` when a paywall is about to be dismissed, before `onDismiss`.
- Android: adds the `EventType.stripeCheckoutStart`, `stripeCheckoutSubmit`, `stripeCheckoutComplete` and `stripeCheckoutFail` events, previously iOS only, for a Stripe checkout embedded in a paywall, and `EventType.teleportOpen`, previously iOS only, when a paywall sends the user to a web flow. Each carries the paywall's `paywallInfo`.
- Android: `SuperwallOptions.maxConfigRetryCount` (default 6), previously iOS only, now sets how many times the SDK retries fetching its configuration after a network failure. Lower it if you want `register`'s `onError` handler to be called sooner when the configuration can't be fetched.
- Adds `SuperwallOptions.enableUserIdSeed`, which derives `user.seed` from the ID passed to `identify()`. The same ID gets the same seed on Android and iOS. Users who are already identified keep their current seed. On iOS it needs Swift Package Manager.
- Android: `PaywallOptions.shouldShowWebRestorationAlert`, previously iOS only, now controls the alert offering to check for subscriptions on the web when web checkout is set up and a restore from a paywall succeeds without restoring what the paywall offers. Set it to `false` to turn the alert off.
- iOS: adds `Superwall.shared.unloadPaywallsForPlacements()` and `Superwall.shared.unloadAllPaywalls()` to free the memory of preloaded paywalls you no longer need. A paywall on screen stays loaded. They need Swift Package Manager, and do nothing on Android.

### Fixes
- Android: `SubscriptionStatus` changes and `subscriptionStatusDidChange` are no longer sent when only an entitlement's dates or renewal state change, such as on each renewal, and an active status whose entitlements are all inactive is now treated as inactive, as on iOS.
- Android: fixes a `:sw-none` product being bought with a free trial (or, for one-time products, a discount offer) when no `PurchaseController` is set. If you use a `PurchaseController`, a `null` `offerId` in `purchaseFromGooglePlay` and `purchaseFromGooglePlayWithReplacement` means buy the base plan with no offer; don't pick a free trial or other offer yourself.
- Android: keeps paywall content clear of side navigation bars in landscape for drawer, modal and fullscreen presentations.
- Android: fixes release builds failing AGP's AAR metadata check because the plugin compiled against API 34 while the Superwall Android SDK's `androidx.activity` and `androidx.core` dependencies need 35. The plugin now compiles against API 35.
- Android: the plugin no longer applies the Kotlin Gradle Plugin on Android Gradle Plugin 9 and later. This removes Flutter's "plugins that apply Kotlin Gradle Plugin" warning and fixes builds failing with "Failed to apply plugin 'kotlin-android'" for apps that set `android.builtInKotlin=true`. Apps on Android Gradle Plugin 8 build as before.
- Android: fixes `triggerFire` events arriving in `SuperwallDelegate.handleSuperwallEvent` without `params`, so `experiment_id` and `variant_id` were missing for third-party cohorting.

## 2.9.0

### Enhancements
- Updates Android SDK to 2.10.2 [View Android SDK release notes](https://github.com/superwall/Superwall-Android/releases/tag/2.10.2).
- Updates iOS SDK to 4.19.1 when the plugin is built with Swift Package Manager [View iOS SDK release notes](https://github.com/superwall/Superwall-iOS/releases/tag/4.19.1). CocoaPods builds stay on 4.18.3 until 4.19 is published to CocoaPods.
- Adds `Superwall.shared.getAssignments()`, which returns the experiment assignments made so far without confirming the rest.
- Adds `Superwall.shared.refreshConfiguration()` to fetch the Superwall configuration again without restarting the app.
- Adds `EventTrackingBehavior` (`all`, `superwallOnly` or `none`) to choose which events the SDK sends to Superwall. Set it with `SuperwallOptions.eventTrackingBehavior` when configuring, or at runtime with `Superwall.shared.setEventTrackingBehavior()`, and read it with `Superwall.shared.getEventTrackingBehavior()`.
- Deprecates `SuperwallOptions.isExternalDataCollectionEnabled` in favour of `SuperwallOptions.eventTrackingBehavior`. It keeps working, and is ignored when `eventTrackingBehavior` is set.
- Adds `Superwall.shared.setInterfaceStyle()` to show paywalls in `InterfaceStyle.light` or `InterfaceStyle.dark`. Pass `null` to follow the system.
- Adds `Superwall.shared.getIntegrationAttributes()` to read the attributes set with `setIntegrationAttribute()` and `setIntegrationAttributes()`.
- `Superwall.shared.setUserAttributes()` now takes a `Map<String, Object?>`. A `null` value removes the attribute.
- Adds `Superwall.shared.cancelAllScheduledNotifications()` to cancel the local notifications Superwall scheduled, such as free trial reminders.
- Android: adds `Superwall.shared.setPushToken()`, `optOutOfNotifications()`, `optInToNotifications()` and `handleNotificationOpen()` for push notifications sent by Superwall. They do nothing on iOS.
- Adds `SuperwallOptions.storeKitVersion` (iOS only) to choose between `StoreKitVersion.storeKit1` and `StoreKitVersion.storeKit2`.
- Adds `PaywallOptions.notificationPermissionsDenied` (iOS only), the alert shown when a paywall asks for notification permissions the user has denied. It's `null` by default, which shows no alert.
- Adds `PaywallOptions.optimisticLoading` and `PaywallOptions.timeoutAfter` (Android only) to show a paywall before its products have loaded, and to fail a presentation when the paywall takes too long to load.
- Adds `PaywallPresentationHandler.onWillDismiss()` (iOS only), called when a paywall is about to be dismissed.
- Adds the `reviewGranted` and `reviewDenied` (Android only), `stripeCheckoutStart`, `stripeCheckoutSubmit`, `stripeCheckoutComplete` and `stripeCheckoutFail` (iOS only), `testModeModalOpen`, `testModeModalClose` and `paywallPageView` event types, delivered to `SuperwallDelegate.handleSuperwallEvent`.
- Adds `SuperwallEvent.pageViewData` (a `PageViewData`) for `paywallPageView`, `permissionName` and `paywallIdentifier` for the permission events, `paywallCount` for the paywall preload events, and `transactionType` (a `TransactionType`, iOS only) for `transactionComplete`.
- Adds `cacheKey`, `buildId`, `shimmerLoadStartTime`, `shimmerLoadCompleteTime`, `presentation` (a `PaywallPresentationInfo` with the `PaywallPresentationStyle`, delay and drawer or popup dimensions), `isScrollEnabled` and `presentationId` to `PaywallInfo`, plus the iOS-only `isLocal` and `introOfferEligibility` (an `IntroOfferEligibility`).
- Adds `Product.store` to the products in `PaywallInfo.products`, and `ProductStore.custom` for products bought through your own checkout.
- Adds `isRevoked`, `renewsAt` and `isInGracePeriod` to `Entitlement`.
- Adds `state` (a `StoreTransactionState`), `payment` (a `StorePayment`) and `appAccountToken` to `StoreTransaction`, plus the Android-only `purchaseToken` and `signature`.
- Adds `subscriptionPeriod` (a `SubscriptionPeriod`) to `StoreProduct`, plus the Android-only `fullIdentifier`, `productType`, `storeFrontCountryCode`, `isCustomProduct` and `customTransactionId`.
- Adds `IntegrationAttribute.singularDeviceId`, the iOS-only `firebaseInstallationId`, and the Android-only `meta`, `amplitude`, `mixpanel`, `googleAds`, `googleAppSetId` and `custom`.
- Adds the `analytics`, `webEntitlements`, `grantedEntitlements` and `customerCenter` (iOS only) and `customerInfo`, `jsEvaluator`, `paywallTransactions`, `nativePurchaseController` and `deepLinks` (Android only) cases to `LogScope`.
- Adds `RedemptionInfo.userAttributes` (iOS only) and `RedemptionPaywallInfo.productIdentifier` to the result of redeeming a web checkout code.
- Adds `Superwall.shared.refreshCustomerInfo()`, which fetches fresh customer info on iOS when the plugin is built with Swift Package Manager. In CocoaPods builds and on Android it returns the same as `getCustomerInfo()`.
- Adds `Superwall.shared.getGrantedEntitlements()` and `setGrantedEntitlements()` (iOS only) for entitlements granted outside of the store, such as by your own server. They persist across `reset()` and `identify()`, and each call to `setGrantedEntitlements()` replaces the previous set.
- Android: adds `Superwall.shared.showAlert()` to show an alert over the presented paywall, completing with `true` when its action button was tapped, `Superwall.shared.openRestoreOnWeb()` to open the page where the user restores their web purchases, and `Superwall.shared.getExternalAccountId()`, the ID purchases are attributed to in Google Play. On iOS, `showAlert()` completes with `false`, `openRestoreOnWeb()` does nothing and `getExternalAccountId()` returns `null`.
- Adds `SuperwallOptions.localResources`, local files that paywalls can load instead of downloading them, keyed by the resource ID set in the paywall editor.
- Adds `LogScope.billing` (Android only).
- `PaywallSkippedReasonHoldout` now has the `experiment` the user is in a holdout of, and adds `PaywallSkippedReasonUserIsSubscribed` (Android only).
- Adds `RedemptionPaywallInfo.product`, a `RedemptionPaywallProduct` with the pricing details of the product bought in a web checkout.
- Adds `introductoryDiscount` and `discounts` (each a `StoreProductDiscount`), `billingPlanType` (a `BillingPlanType`) and `isBillingPlanAvailable` to `StoreProduct` (iOS only). `StoreProduct.customTransactionId` is also available on iOS when the plugin is built with Swift Package Manager.
- Adds typed event details to `SuperwallEvent`: `attributionMatchInfo` (an `AttributionMatchInfo`) for `attributionMatch`; `customerCenterAction`, `customerCenterPathId`, `customerCenterProductId`, `customerCenterSurveyId`, `customerCenterSurveyOptionId`, `customerCenterRefundStatus`, `customerCenterScreen` (a `CustomerCenterScreenType`) and the iOS-only `customerCenterPresentationStyle` (a `CustomerCenterPresentationStyle`) for the Customer Center events; and the Android-only `fromCustomerInfo` and `toCustomerInfo` for `customerInfoDidChange`, `resourceUrl` for a paywall resource that failed to load, and `shimmerDuration` for `shimmerViewComplete`.
- Adds the `PaywallView` widget, which embeds the paywall of a placement in your own widget tree on Android and iOS instead of presenting it over the app. Give it a `placement` and optional `params`; `onPresent`, `onSkip` and `onError` report what happened, and `onFinished` delivers the `PaywallResult` (purchased, restored or declined) along with whether the paywall was dismissed, in which case your app should remove the widget. `loadingBuilder`, `skippedBuilder` and `errorBuilder` customise what's shown while the paywall loads, when it's skipped and when it can't be retrieved. `onLoadingStateChanged` (with the new `PaywallLoadingState`) and `onCustomCallback` are iOS only. Call `Superwall.configure()` first, and use a different placement for each `PaywallView` mounted at the same time.
- `EventType`, `LogScope`, `IntegrationAttribute` and `ProductStore` have new values, and `PaywallSkippedReason` has the new `PaywallSkippedReasonUserIsSubscribed` subclass. An exhaustive `switch` over any of them without a `default` needs the new cases.

### Fixes
- iOS: fixes `transactionRestore` events being delivered to `SuperwallDelegate.handleSuperwallEvent` as `transactionComplete`, and `attributionMatch` events being delivered as `customPlacement`. If you relied on either, update your event handling.
- Fixes a paywall resource that failed to load being delivered to `SuperwallDelegate.handleSuperwallEvent` as `paywallResponseLoadFail`. It now has its own `paywallResourceLoadFail` event type.
- Android: fixes the `integrationAttributes`, `reviewRequested`, `customerInfoDidChange`, `enrichmentStart`, `enrichmentComplete` and `enrichmentFail` events being delivered as `customPlacement`.
- Android: fixes integration attributes set with `setIntegrationAttribute()` and `setIntegrationAttributes()` being dropped. They were sent as `$`-prefixed user attributes, which the Android SDK ignores, and are now set through its integration attributes API.
- Android: fixes the log level passed in `SuperwallOptions.logging` being ignored and always set to debug.

## 2.8.0

### Enhancements
- Updates Android SDK to 2.9.0 [View Android SDK release notes](https://github.com/superwall/Superwall-Android/releases/tag/2.9.0).
- Updates iOS SDK to 4.18.3 [View iOS SDK release notes](https://github.com/superwall/Superwall-iOS/releases/tag/4.18.3).
- Adds Android support for `SuperwallOptions.adConsent`, `Superwall.shared.setAdConsent()` and `Superwall.shared.getAdConsent()`, previously iOS only, to report a user's ad consent (`AdConsent`, with `adUserData` and `adPersonalization`, each an `AdConsentStatus` of `granted` or `denied`), which Superwall passes on with the conversions it uploads to Google Ads and Meta. If it's never set, the SDK uses the consent stored by an IAB TCF consent banner when GDPR applies, and otherwise defaults to granted; apps with users in the EEA, UK or Switzerland that don't use a TCF banner should set it from their consent flow. Both are reported as denied while event tracking is off.
- Android: adds best-effort public IPv4 and IPv6 device attributes for apps using the Superwall MMP, and the IPv4 attribute for apps that set an AppsFlyer ID. Apps that use the MMP or set an AppsFlyer ID should declare IP address collection in their Play Console data safety form.
- Android: adds install attribution matching. If the app has performance marketing integrations set up on the Superwall dashboard, the SDK matches the install to the ad click that led to it, once per install within 7 days of install, and adds the resulting `acquisition_*` attributes to user attributes for use in charts and audiences. The result is delivered to `SuperwallDelegate.handleSuperwallEvent` as the new `attributionMatch` event type, with `provider`, `matched` and, when available, `source`, `confidence`, `match_score` and `reason` in `params`.
- Android: adds subscription replacement. When a paywall's Purchase action is set to replace an existing subscription, the purchase upgrades, downgrades or switches the user's active Google Play subscription that shares an entitlement with the new product instead of buying a second one.
- Android: adds `PurchaseController.purchaseFromGooglePlayWithReplacement(productId, basePlanId, offerId, replacement)`, called instead of `purchaseFromGooglePlay` when a purchase replaces an existing subscription. Its `ProductReplacement` carries the `ProductReplacementMode` (`storeDefault`, `chargeProrated` or `chargeFullPrice`) and the old product's ID and purchase token, so a custom purchase controller can perform the replacement. The default implementation calls `purchaseFromGooglePlay`, so purchase controllers that extend `PurchaseController` keep working; ones that `implements` it need to add the method.

### Fixes
- iOS: fixes entitlements becoming inactive while an App Store subscription is in a billing grace period, when using StoreKit 2. During the grace period, a subscription transaction's `isActive` stays `true` and its `expirationDate` is when the grace period ends.
- iOS: moves the SDK's database out of the root of Application Support into its own folder. Existing data is moved over on first launch.
- Android: fixes paywalls not running post-purchase actions, such as navigating to a thank-you page, after a one-time product purchase.
- Android: fixes web checkout codes passed through the Play install referrer never being redeemed. A code is now redeemed once, on the first launch after install.
- Android: fixes a band of the host window showing beside the display cutout around a Fullscreen, Push or no-animation paywall shown with `PresentationHost.inWindow`.

## 2.7.0

### ⚠️ iOS: minimum deployment target is now iOS 15

The iOS SDK 4.18.0 raises its minimum deployment target from iOS 13 to iOS 15 and requires Xcode 26 (Swift 6.2) or later to build. The plugin's minimum iOS version goes from 14.0 to 15.0 to match, so set `platform :ios, '15.0'` in your `ios/Podfile` and `IPHONEOS_DEPLOYMENT_TARGET` to 15.0 in your Xcode project.

### Enhancements
- Updates Android SDK to 2.8.8 [View Android SDK release notes](https://github.com/superwall/Superwall-Android/releases/tag/2.8.8).
- Updates iOS SDK to 4.18.2 [View iOS SDK release notes](https://github.com/superwall/Superwall-iOS/releases/tag/4.18.2).
- Adds the Customer Center on Android and iOS, a self-service screen where users can view and restore their purchases, manage, cancel or change a subscription, request a refund, manage a web subscription and contact support. Present it with `Superwall.shared.presentCustomerCenter()`, dismiss it with `Superwall.shared.dismissCustomerCenter()`, and configure it with `SuperwallOptions.customerCenter` or by passing a `CustomerCenterConfiguration` when presenting.
- Adds `CustomerCenterDelegate`, passed to `presentCustomerCenter()`, to decide whether purchases are restored and to hear about selected actions, survey responses, refund requests and dismissal.
- Adds `CustomerCenterSupport.checksAppStoreForUpdates` (iOS only) to turn off the App Store lookup for the Customer Center's update banner.
- Adds the `customerCenterOpen`, `customerCenterClose`, `customerCenterAction`, `customerCenterSurveyResponse` and `customerCenterRefundRequest` event types, delivered to `SuperwallDelegate.handleSuperwallEvent` with their details in `params`.
- Adds `SuperwallOptions.adConsent`, `Superwall.shared.setAdConsent()` and `Superwall.shared.getAdConsent()` (iOS only) to report a user's ad consent (`AdConsent`, with `adUserData` and `adPersonalization`, each an `AdConsentStatus` of `granted` or `denied`), which Superwall passes on with the conversions it uploads to Google Ads and Meta. If it's never set, the iOS SDK uses the consent stored by an IAB TCF consent banner when GDPR applies, and otherwise defaults to granted; apps with users in the EEA, UK or Switzerland that don't use a TCF banner should set it from their consent flow. `setAdConsent()` does nothing on Android and `getAdConsent()` throws an `UnsupportedError` there.
- Adds the iOS-only `teleportOpen` event type, tracked with the paywall's info when a paywall sends the user to a web flow such as its checkout page, and `teleportReturn`, tracked instead of `deepLink` when a return link brings the user back to the app.
- iOS: adds return links, `yourscheme://superwall/return` and `https://<subdomain>.superwall.link/app-link/superwall/return`, which bring the user back to your app from a Superwall web flow and leave the paywall open. To open your app from a teleported web flow without the Open in App alert, add `applinks:<subdomain>.superwall.link` to your app's associated domains. Pass the link to `Superwall.shared.handleDeepLink()` as usual.
- iOS: a web purchase from a paywall's checkout page now finishes like an App Store purchase: once the code is redeemed, the paywall runs the purchase button's after-purchase actions, and it's dismissed as purchased only when those actions close it.
- Adds `PaywallOptions.presentationHost` (Android only, experimental). Set it to `PresentationHost.inWindow` to show paywalls as an overlay in the presenting activity's own window instead of launching a separate `SuperwallPaywallActivity`. All presentation styles, back handling, surveys, trial reminder notifications, permission requests and web checkout work in this mode. If the activity is destroyed while the paywall is showing, including by a configuration change it doesn't handle itself, the paywall is dismissed. The default stays `PresentationHost.activity`. It has no effect on iOS.
- Adds `IntegrationAttribute.airbridgeId` for the Airbridge Device ID from `Airbridge.fetchDeviceUUID`, on both Android and iOS. Set it with `Superwall.shared.setIntegrationAttribute()` or `setIntegrationAttributes()`. On iOS, it is kept when you reset or identify a different user.
- iOS: adds best-effort public IPv4 and IPv6 device attributes for apps using the Superwall MMP, and the IPv4 attribute for apps that set an AppsFlyer ID. Apps that use the MMP or set an AppsFlyer ID should declare IP address collection in their privacy manifest.

### Fixes
- Android: a paywall whose webview can't load, because every URL and retry has been used up, is now dismissed as declined with the `PaywallCloseReason.webViewFailedToLoad` close reason, matching iOS. The `registerPlacement` handler gets `onDismiss` and then the feature block for a non-gated placement, or `onError` for a gated one.
- Fixes Android `getCustomerInfo()` returning empty purchase and entitlement lists when the native SDK has customer info.
- Fixes Android `customerInfoStream` throwing `MissingPluginException`, and forwards `customerInfoDidChange` delegate callbacks with the old and new customer info.
- Preserves Android entitlement product IDs, activity, offer type, store, renewal and expiry details, and implements native product-to-entitlement lookup.

## 2.6.0

### Enhancements
- Updates Android SDK to 2.8.4 [View Android SDK release notes](https://github.com/superwall/Superwall-Android/releases/tag/2.8.4).
- Updates iOS SDK to 4.17.0 [View iOS SDK release notes](https://github.com/superwall/Superwall-iOS/releases/tag/4.17.0).
- Adds `Superwall.shared.getProducts(productIds)` to fetch `StoreProduct`s (including price, localized price and currency code) outside of a paywall. Unknown identifiers are omitted.
- Adds `Superwall.shared.purchase(productId)` to purchase a product through Superwall outside of a paywall, returning the native `PurchaseResult`. Purchase controller and observer mode behavior matches the native SDKs.
- Adds Android-only `Superwall.shared.queryInAppPurchases()`, returning owned one-time purchases in the `PURCHASED` state with their product IDs and purchase tokens, so the benefit can be granted before calling `consume()`.


### ⚠️ Android: Google Play Billing Library 9 migration

This release moves the Android SDK from 2.7.x to 2.8.x, which updates the Google Play Billing Library from 8.0.0 to 9.1.0. See the [Play Billing Library 9 migration guide](https://developer.android.com/google/play/billing/migrate-gpblv9) for the full list of changes. The notes below are copied from the [Android SDK 2.8.0 release notes](https://github.com/superwall/Superwall-Android/releases/tag/2.8.0).

- **Impact:** if your app still calls the removed Billing Library APIs (`SkuDetails`, `SkuDetailsParams`, `querySkuDetailsAsync`, `queryPurchaseHistoryAsync`, `BillingClient.SkuType`, or the no-arg `enablePendingPurchases()`), it will no longer compile once it picks up Billing 9 through this SDK. Migrate those call sites to the `ProductDetails` APIs before upgrading; the [migration guide](https://developer.android.com/google/play/billing/migrate-gpblv9) has a mapping of every removed API to its replacement.
- **Please test your billing and purchasing flows before shipping this upgrade.** Because the Billing Library is resolved to a single version across your app, upgrading Superwall also upgrades Billing for everything else that depends on it. If you use Google Play Billing directly, or another subscription provider such as RevenueCat, Adapty or Purchasely, make sure that provider's SDK supports Billing 9 and run through purchase, restore and subscription-status flows end to end.
- **If you use other subscription management libraries (RevenueCat, Purchasely, Adapty) and they do not support Play Billing 9:** you can pin the Billing Client version to 8 in the following way.

  Add this to your app module's `android/app/build.gradle.kts`, outside the `android { }` block:

  ```kotlin
  configurations.all {
      resolutionStrategy.force("com.android.billingclient:billing:8.3.0")
  }
  ```

  Or in Groovy (`android/app/build.gradle`):

  ```groovy
  configurations.all {
      resolutionStrategy.force 'com.android.billingclient:billing:8.3.0'
  }
  ```

  You can confirm which version you end up with via `./gradlew :app:dependencies --configuration releaseRuntimeClasspath` (run from your `android/` directory) — look for `com.android.billingclient:billing:9.1.0 -> 8.3.0`. Billing 8 still satisfies Google's August 31, 2026 requirement, so this is a safe interim state, and no Superwall functionality is lost: the SDK works on both 8.x and 9.x.

  Note that a `-dontwarn com.android.billingclient.api.QueryPurchaseHistoryParams` ProGuard rule is **not** a fix. It silences the R8 error and lets the build through, but then throws at runtime.
- Billing Library 9 requires Android 6.0 (API 23). This plugin already requires `minSdkVersion 26`, so no change is needed on the Flutter side.

### Behavior Changes
- Android: system back presses are now forwarded into the paywall as a `back_button_input` message instead of dismissing it directly. Multi-page paywalls navigate back one page, and paywalls with nowhere to go back (root page, single page) close through the standard manual-close path, so single-page paywalls dismiss the same as before. When `reroute_back_button` is enabled in Paywall settings, the `PaywallOptions.onBackPressed` callback keeps first refusal before the press is forwarded. Paywalls built on runtimes that predate `back_button_input` ignore the press until republished.

## 2.5.0

### Enhancements
- Adds Swift Package Manager (SPM) support for iOS, alongside the existing CocoaPods support. This removes the "plugin does not support Swift Package Manager" warning under Flutter 3.44+ while remaining fully backward compatible with CocoaPods.
- Updates Android SDK to 2.7.24 [View Android SDK release notes](https://github.com/superwall/Superwall-Android/releases/tag/2.7.24).
- Updates iOS SDK to 4.16.3 [View iOS SDK release notes](https://github.com/superwall/Superwall-iOS/releases/tag/4.16.3).

## 2.4.12

### Enhancements
- Updates Android SDK to 2.7.11 [View Android SDK release notes](https://github.com/superwall/Superwall-Android/releases/tag/2.7.11).
- Updates iOS SDK to 4.14.2 [View iOS SDK release notes](https://github.com/superwall/Superwall-iOS/releases/tag/4.14.2).
- Adds `preloadDeviceOverrides` option to `PaywallOptions` to override `shouldPreload` per device tier (Android only)
- Exports `PresentationResult`, `StoreTransaction`, `TransactionProduct` from the public package
- Fixes `PurchaserInfo.storeIdentifiers` leaking the internal Pigeon type instead of the public `StoreIdentifiers` sealed class

## 2.4.11

### Enhancements
- Updates iOS SDK to 4.14.1 [View iOS SDK release notes](https://github.com/superwall/Superwall-iOS/releases/tag/4.14.1).
- Updates Android SDK to 2.7.8 [View Android SDK release notes](https://github.com/superwall/Superwall-Android/releases/tag/2.7.8).
- Adds `appstackId` integration attribute for Appstack integration support
- Adds `testModeBehavior` option to `SuperwallOptions` to control when the SDK enters test mode (automatic, whenEnabledForUser, never, always)
- Adds `shouldObservePurchases` option to `SuperwallOptions` to observe purchases made outside of Superwall
- Adds `shouldBypassAppTransactionCheck` option to `SuperwallOptions` (iOS only)
- Adds `maxConfigRetryCount` option to `SuperwallOptions` (iOS only)
- Adds `useMockReviews` option to `SuperwallOptions` (Android only)

## 2.4.10

### Updates
- Updates pigeon to 26.1.5 to support analyzer 9.+.+ versions

## 2.4.9

## Enhancements
- Updates iOS SDK to 4.13.0 [View iOS SDK release notes](https://github.com/superwall/Superwall-iOS/releases/tag/4.13.0).
- Updates Android SDK to 2.7.1 [View Android SDK release notes](https://github.com/superwall/Superwall-Android/releases/tag/2.7.1).


## 2.4.8

## Enhancements
- Adds `onCustomCallback` method to `PaywallPresentationHandler` that allows invoking custom callbacks and passing data from and to the paywall
- Updates iOS SDK to 4.12.10 [View iOS SDK release notes](https://github.com/superwall/Superwall-iOS/releases/tag/4.12.10).
- Updates Android SDK to 2.7.0 [View Android SDK release notes](https://github.com/superwall/Superwall-Android/releases/tag/2.7.0).
  
### Fixes

- Fixes an issue where `IdentityOptions` passed to `identify()` were not being sent to the native SDK due to a variable shadowing bug.

## 2.4.7

### Enhancements

- Updates iOS SDK to 4.12.7 [View iOS SDK release notes](https://github.com/superwall/Superwall-iOS/releases/tag/4.12.7).
- Updates Android SDK to 2.6.8 [View Android SDK release notes](https://github.com/superwall/Superwall-Android/releases/tag/2.6.8).

## 2.4.6

## Enhancements

- Adds `isActive` convenience property on the `SubscriptionStatus` class
- Adds support for `SuperwallOptions.paywalls.onBackPressed` callback to react to back button presses on Android

## 2.4.5

### Enhancements

- Updates iOS SDK to 4.10.6 [View iOS SDK release notes](https://github.com/superwall/Superwall-iOS/releases/tag/4.10.6).
- Updates Android SDK to 2.6.5 [View Android SDK release notes](https://github.com/superwall/Superwall-Android/releases/tag/2.6.5).

## 2.4.4

## Enhancements

- Adds `Superwall.shared.consume(purchaseToken)` method to allow consuming inapp purchases
- Updates Android SDK to 2.6.2 [View Android SDK release notes](https://github.com/superwall/Superwall-Android/releases/tag/2.6.2).

## 2.4.3

### Enhancements

- Updates Android SDK to 2.6.1 [View Android SDK release notes](https://github.com/superwall/Superwall-Android/releases/tag/2.6.1).

## 2.4.2

### Enhancements

- Exposes `Superwall.shared.overrideProductsByName` variable.

## 2.4.1

### Enhancements

- Updates iOS SDK to 4.7.0 [View iOS SDK release notes](https://github.com/superwall/Superwall-iOS/releases/tag/4.7.0).
- Updates Android SDK to 2.5.1 [View Android SDK release notes](https://github.com/superwall/Superwall-Android/releases/tag/2.5.1). Note: This contains an update to Play Billing 8.
- Adds `overrideProductsByName` to `PaywallOptions` - allows globally overriding products on any paywall by product name.
- Adds `shouldShowWebPurchaseConfirmationAlert` to `PaywallOptions` - shows localized alert confirming successful web checkout purchases (iOS only).

### Fixes

- Fixes missing paywall info

## 2.4.0

## Enhancements

- Updates Android SDK to 2.3.1 [View Android SDK release notes](https://github.com/superwall/Superwall-Android/releases/tag/2.3.1).

## 2.3.5

### Fixes

- Adds `params` mapping back to `EventInfo` for easier forwarding to analytics

## 2.3.4

### Enhancements

- Updates iOS SDK to 4.5.2 [View iOS SDK release notes](https://github.com/superwall/Superwall-iOS/releases/tag/4.5.2).
- Updates Android SDK to 2.2.3 [View Android SDK release notes](https://github.com/superwall/Superwall-Android/releases/tag/2.2.3).

### Fixes

- Fixes issue where `shouldShowWebRestorationAlert` wasn't getting through to the iOS `PaywallOptions`.

## 2.3.3

### Enhancements

- Exposes `shouldShowWebRestorationAlert` in `PaywallOptions`.

## 2.3.2

### Enhancements

- Expose `getPresentationResult` method
- Updates Android SDK to 2.2.2 [View Android SDK release notes](https://github.com/superwall/Superwall-Android/releases/tag/2.2.2).

## 2.3.1

### Enhancements

- Updates Android SDK to 2.1.2 [View Android SDK release notes](https://github.com/superwall/Superwall-Android/releases/tag/2.1.2).

### Fixes

- Fixes issue with `registerPlacement` blocking

## 2.3.0

### Enhancements

- Exposes `ConfirmedAssignments` and `StoreProduct` to `superwallkit_flutter`.
- Adds `Superwall.shared.getDeviceAttributes()`, which returns the device attributes that are used when evaluating audience filters.
- Updates iOS SDK to 4.4.1 [View iOS SDK release notes](https://github.com/superwall/Superwall-iOS/releases/tag/4.4.1).
- Updates Android SDK to 2.1.1 [View Android SDK release notes](https://github.com/superwall/Superwall-Android/releases/tag/2.1.1).

### Fixes

- Fixes issue where `SuperwallEventInfo` didn't contain all expected variables.
- Fixes issue when building for app that deploys with a minimum version of iOS 13.

## 2.2.2

### Fixes

- Fixes issue with paywall presentation handlers not working.

## 2.2.1

### Fixes

- Fixes issue with iOS side of project not building.

## 2.2.0

### Fixes

- Fixes missing Event info

### Enhancements

- Updates iOS SDK to 4.3.11 [View iOS SDK release notes](https://github.com/superwall/Superwall-iOS/releases/tag/4.3.11)
- Updates Android SDK to 2.1.0 [View Android SDK release notes](https://github.com/superwall/Superwall-Android/releases/tag/2.1.0)

## 2.2.0-beta.2

### Enhancements

- Updates iOS SDK to 4.3.8 [View iOS SDK release notes](https://github.com/superwall/Superwall-iOS/releases/tag/4.3.8)

## 2.2.0-beta.1

### Enhancements

- Adds support for web checkout.
- Updates kotlin version of the underlying Android SDK to 2.0.21

- Updates iOS SDK to 4.3.5 [View iOS SDK release notes](https://github.com/superwall/Superwall-iOS/releases/tag/4.3.5)
- Updates iOS SDK to 2.1.0-beta.2 [View iOS SDK release notes](https://github.com/superwall/Superwall-Android/releases/tag/2.1.0-beta.2)

## 2.1.0

### Enhancements

- Updates Android SDK to 2.0.8 [View Android SDK release notes](https://github.com/superwall/Superwall-Android/releases/tag/2.0.8)
- Updates iOS SDK to 4.3.0 [View iOS SDK release notes](https://github.com/superwall/Superwall-iOS/releases/tag/4.3.0)

## 2.1.0-beta.2

### Enhancements

- Adds `restorePurchases` function
- Updates Android SDK to 2.0.6 [View Android SDK release notes](https://github.com/superwall/Superwall-Android/releases/tag/2.0.6)
- Updates iOS SDK to 4.2.0 [View iOS SDK release notes](https://github.com/superwall/Superwall-iOS/releases/tag/4.2.0)

## 2.1.0-beta.1

### Enhancements

- Reworks the SDK's beneath the surface to rely on Pigeon codegen
- Improves stability
- Improved correctness of the SDK

### Note:

- This could include some potentially breaking changes. If you find some, please open an issue or reach out to the team.

## 2.0.8

### Enhancements

- Updates iOS SDK to 4.0.6 [View iOS SDK release notes](https://github.com/superwall/Superwall-iOS/releases/tag/4.0.6)
- Updates Android SDK to 2.0.5 [View Android SDK release notes](https://github.com/superwall/Superwall-Android/releases/tag/2.0.5)

## 2.0.7

### Fixes

- Fixes issue when accessing `presentedByPlacement*` properties from a custom placement

## 2.0.6

## Enhancements

- Adds a subscription stream example in the example app

## Fixes

- Fixes issue with second subscriber not receiving the `SubscriptionStatus` broadcast stream
- Fixes issue with `PurchasedPaywallResult` not properly deserialising in `onDismiss`

## 2.0.5

### Enhancements

- Update `SuperwallPlacement` to `SuperwallEvent`
- Update `PlacementType` to `EventType`
- Updates Android SDK to 2.0.3 [View Android SDK release notes](https://github.com/superwall/Superwall-Android/releases/tag/2.0.3)
- Updates iOS SDK to 4.0.3 [View iOS SDK release notes](https://github.com/superwall/Superwall-iOS/releases/tag/4.0.3)

## 2.0.4

### Enhancements

- Updates onDismissHandler to now receive a PaywallResult also
- Updates Android SDK to 2.0.2 [View Android SDK release notes](https://github.com/superwall/Superwall-Android/releases/tag/2.0.2)
- `handleSuperwallPlacement(SuperwallPlacementInfo eventInfo)` has been replaced with `handleSuperwallEvent(SuperwallEventtInfo eventInfo)`

## 2.0.3

### Fixes

- Fixes BridgeInstance crashes
- Adds awaiting on shared instance of BridgeCreator to avoid crashes when plugin is yet to attach

## 2.0.2

- Updates iOS SDK to 1.5.4 [View iOS SDK release notes](https://github.com/superwall-me/Superwall-iOS/releases/tag/4.0.1)
- Updates Android SDK to 2.0.1 [View Android SDK release notes](https://github.com/superwall-me/Superwall-Android/releases/tag/2.0.1)

## 2.0.1

- Upgrades iOS SDK to 4.0.0 [View iOS SDK release notes](https://github.com/superwall-me/Superwall-iOS/releases/tag/4.0.0)

## 2.0.0

###

- Adds entitlements to subscriptions, allowing you to set them using:
  - `await Superwall.shared.setSubscriptionStatus(status)` by passing in one of:
    - `SubscriptionStatusActive(entitlements: entitlements))`
      - Note: Passing in empty entitlements will set the subscription status to inactive
    - `SubscriptionStatusInactive`
    - `SubscriptionStatusUnknown`
- Subscribing to subscription status updates via stream `Superwall.shared.subscriptionStatus`
- `SuperwallBuilder` which will automatically update the state whenever subscription status changes
- `Superwall.shared.registerEvent` has now been replaced with `Superwall.shared.registerPlacement`
- `handleSuperwallEvent(SuperwallEventInfo eventInfo)` has been replaced with `handleSuperwallPlacement(SuperwallPlacementInfo placementInfo)`
- `PaywallPresentationHandler.onDismiss` now has 2 arguments, `PaywallInfo` and `PaywallResult`

## 2.0.0-alpha.1

- Adds entitlements to subscriptions, allowing you to set them using:
- `await Superwall.shared.setSubscriptionStatus(status)` by passing in one of:
  - `SubscriptionStatusActive(entitlements: entitlements))`
    - Note: Passing in empty entitlements will set the subscription status to inactive
  - `SubscriptionStatusInactive`
  - `SubscriptionStatusUnknown`
- Subscribing to subscription status updates via stream `Superwall.shared.subscriptionStatus`
- `SuperwallBuilder` which will automatically update the state whenever subscription status changes
- `Superwall.shared.registerEvent` has now been replaced with `Superwall.shared.registerPlacement`
- `handleSuperwallEvent(SuperwallEventInfo eventInfo)` has been replaced with `handleSuperwallPlacement(SuperwallPlacementInfo placementInfo)`

## 1.3.11

### Fixes

- Fixes BridgeInstance crashes
- Adds awaiting on shared instance of BridgeCreator to avoid crashes when plugin is yet to attach

## 1.3.10

### Fixes

- Fixes an issue on iOS where the plugin could get registered multiple times resulting in a `MissingPluginException`.

## 1.3.9

### Fixes

- Fixes a compatibility issue with `WorkManager` and other isolate-running libraries where the plugin would detach and cause a `Missing Activity` or `BridgeCreator` exception

### Enhancements

- Updates Android SDK to 1.5.4 [View Android SDK release notes](https://github.com/superwall-me/Superwall-Android/releases/tag/1.5.4)

## 1.3.8

### Fixes

- Removes unnecessary date comparison from PurchaseController example code.

## 1.3.7

### Enhancements

- Upgrades iOS SDK to 3.12.1 [View iOS SDK release notes](https://github.com/superwall-me/Superwall-iOS/releases/tag/3.12.1)

## 1.3.6

### Enhancements

- Updates Android SDK to 1.5.1 [View Android SDK release notes](https://github.com/superwall-me/Superwall-Android/releases/tag/1.5.1)

## 1.3.5

### Enhancements

- Upgrades iOS SDK to 3.12.0 [View iOS SDK release notes](https://github.com/superwall-me/Superwall-iOS/releases/tag/3.12.0)
- Updates Android SDK to 1.5.0 [View Android SDK release notes](https://github.com/superwall-me/Superwall-Android/releases/tag/1.5.0)

### Fixes

- Fixes issue with `PaywallInfoBridge` and other bridges throwing NPE when reattaching to activities from deep sleep.

## 1.3.4

### Enhancements

- Adds `setLocaleIdentifier(_:)` and `getLocaleIdentifier()`.

## 1.3.3

- Upgrades Android SDK to 1.3.1 [View Android SDK release notes](https://github.com/superwall-me/Superwall-Android/releases/tag/1.3.1)
- This fixes the issue when using Superwall with some SDK's would cause a crash (i.e. Smartlook SDK)

## 1.3.2

- Updates project linting and formatting to be consistent with the Flutter style
- Removes rogue logging statements by matching them with the provided Log level
- Adds `passIdentifiersToPlayStore` to `SuperwallOptions` which allows you to pass user identifiers to the Play Store purchases as account identifiers. This is useful for tracking user purchases in the Play Store console.

## 1.3.1

### Enhancements

- Upgrades Android SDK to 1.3.0 [View Android SDK release notes](https://github.com/superwall-me/Superwall-Android/releases/tag/1.3.0)
- Upgrades iOS SDK to 3.10.1 [View iOS SDK release notes](https://github.com/superwall-me/Superwall-iOS/releases/tag/3.10.1)
- Adds `confirmAllAssignments` method to `Superwall` which confirms assignments for all placements and returns an array of all confirmed experiment assignments. Note that the assignments may be different when a placement is registered due to changes in user, placement, or device parameters used in audience filters.

## 1.3.0

### Enhancements

- Upgrades iOS SDK to 3.9.1. [View iOS SDK release notes](https://github.com/superwall-me/Superwall-iOS/releases/tag/3.9.1)
- Upgrades Android SDK to 1.2.7 [View Android SDK release notes](https://github.com/superwall-me/Superwall-Android/releases/tag/1.2.7)
- Exposes the `SuperwallOption` `collectAdServicesAttribution` for iOS. When `true`, this collects the AdServices attribute token, which will be process by our backend. Adds `adServicesTokenRequest_start`, `adServicesTokenRequest_complete`, and `adServicesTokenRequest_fail`.
- Exposes `getConfigurationStatus()`, which replaces `getIsConfigured()`. This returns either `ConfigurationStatusPending`, `ConfigurationStatusConfigured`, or `ConfigurationStatusFailed`.

## 1.2.2

### Enhancements

- Upgrades Android SDK to 1.2.4 [View Android SDK release notes](https://github.com/superwall-me/Superwall-Android/releases/tag/1.2.4)

### Fixes

- Reapply the single bridge instance limit to fix issues with `setDelegate` where plugins with multiple isolates are used
- Fixes stateful bridges by applying new state when invoking create, resolving issues seen in #23

## 1.2.1

### Enhancements

- Upgrades Android SDK to 1.2.3 [View Android SDK release notes](https://github.com/superwall-me/Superwall-Android/releases/tag/1.2.3)
- Upgrades iOS SDK to 3.7.2. [View iOS SDK release notes](https://github.com/superwall-me/Superwall-iOS/releases/tag/3.7.2)

## 1.2.0

### Enhancements

- Upgrades Android SDK to 1.2.0 [View Android SDK release notes](https://github.com/superwall-me/Superwall-Android/releases/tag/1.2.0)

### Fixes

- Updates `compileSDKVersion` to 34 fixing build issues on Android.

## 1.1.9

### Enhancements

- Upgrades Android SDK to 1.1.8. [View Android SDK release notes](https://github.com/superwall-me/Superwall-Android/releases/tag/1.1.8)

### Fixes

- Bumps minimum Kotlin version to 1.8.0 and Android Gradle Plugin to 8.1.0 to be able to be
  compatible with the latest Android SDK. This was necessary for important bug fixes.
- SW-2868: Fixes transaction issues caused by hot restart.

## 1.1.8

### Enhancements

- Upgrades iOS SDK to 3.6.6. [View iOS SDK release notes](https://github.com/superwall-me/Superwall-iOS/releases/tag/3.6.6)
- Upgrades Android SDK to 1.1.7. [View Android SDK release notes](https://github.com/superwall-me/Superwall-Android/releases/tag/1.1.7)

## 1.1.7

### Enhancements

- Upgrades iOS SDK to 3.6.5. [View iOS SDK release notes](https://github.com/superwall-me/Superwall-iOS/releases/tag/3.6.5)

## 1.1.6

### Enhancements

- Upgrades Android SDK to 1.1.6. [View Android SDK release notes](https://github.com/superwall-me/Superwall-Android/releases/tag/1.1.6)

## 1.1.5

### Enhancements

- Upgrades Android SDK to 1.1.5. [View Android SDK release notes](https://github.com/superwall-me/Superwall-Android/releases/tag/1.1.5)

## 1.1.4

### Enhancements

- Upgrades Android SDK to 1.1.4. [View Android SDK release notes](https://github.com/superwall-me/Superwall-Android/releases/tag/1.1.4)
- Upgrades iOS SDK to 3.6.2. [View iOS SDK release notes](https://github.com/superwall-me/Superwall-iOS/releases/tag/3.6.2)
- Adds `identityAlias` `SuperwallEvent`.

### Fixes

- Updates the UUID framework dependency to the latest version to prevent conflicts.

## 1.1.3

### Fixes

- Fixes crash that occurred if an Android foreground service was started and the app was relaunched from a cold start.

## 1.1.2

### Enhancements

- Upgrades Android SDK to 1.1.2. [View Android SDK release notes](https://github.com/superwall-me/Superwall-Android/releases/tag/1.1.2)
- Upgrades iOS SDK to 3.6.1. [View iOS SDK release notes](https://github.com/superwall-me/Superwall-iOS/releases/tag/3.6.1)

## 1.1.1

### Fixes

- Fixes `LocalNotification` issue that was trying to initialise an `int` with a `double`.

## 1.1.0

### Enhancements

- Upgrades Android SDK to 1.1.1. [View Android SDK release notes](https://github.com/superwall-me/Superwall-Android/releases/tag/1.1.1)
- Upgrades iOS SDK to 3.6.0. [View iOS SDK release notes](https://github.com/superwall-me/Superwall-iOS/releases/tag/3.6.0)

## 1.0.1

### Fixes

- Fixes issue with invalid imports due to a breaking change on Android.

## 1.0.0

### Enhancements

- Upgrades Android SDK to 1.0.0. [View Android SDK release notes](https://github.com/superwall-me/Superwall-Android/releases/tag/1.0.0)
- Upgrades iOS SDK to 3.5.0. [View iOS SDK release notes](https://github.com/superwall-me/Superwall-iOS/releases/tag/3.5.0)
