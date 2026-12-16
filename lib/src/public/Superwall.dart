import 'dart:async';
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, TargetPlatform;
import 'package:flutter/widgets.dart';
import 'package:superwallkit_flutter/src/generated/superwallhost.g.dart'
    as generated;
import 'package:superwallkit_flutter/src/generated/superwallhost.g.dart';
import 'package:superwallkit_flutter/src/private/ConfigureCompletionProxy.dart';
import 'package:superwallkit_flutter/src/private/CustomerCenterDelegateProxy.dart';
import 'package:superwallkit_flutter/src/private/FeatureBlockProxy.dart';
import 'package:superwallkit_flutter/src/private/OnBackPressedProxy.dart';
import 'package:superwallkit_flutter/src/private/PaywallPresentationHandlerProxy.dart';
import 'package:superwallkit_flutter/src/private/PurchaseControllerProxy.dart';
import 'package:superwallkit_flutter/src/public/ConfigurationStatus.dart';
import 'package:superwallkit_flutter/src/public/ConfirmedAssignments.dart';
import 'package:superwallkit_flutter/src/public/PresentationResult.dart';
import 'package:superwallkit_flutter/src/public/SuperwallOptions.dart'
    show SuperwallOptionsInternal;
import 'package:superwallkit_flutter/superwallkit_flutter.dart';

// The primary class for integrating Superwall into your application.
// After configuring via `configure(apiKey: purchaseController: options: completion:)`,
// it provides access to all its features via instance functions and variables.
class Superwall {
  static final Superwall _superwall = Superwall._();
  static final generated.PSuperwallHostApi hostApi =
      generated.PSuperwallHostApi();

  // Private constructor
  Superwall._();

  // Getter for the shared instance
  static Superwall get shared {
    return _superwall;
  }

  // Static method to configure the Superwall instance
  static Superwall configure(String apiKey,
      {PurchaseController? purchaseController,
      SuperwallOptions? options,
      Function? completion}) {
    final purchaseControllerHost =
        purchaseController != null ? generated.PPurchaseControllerHost() : null;

    final proxy = purchaseController != null
        ? PurchaseControllerProxy.register(purchaseController)
        : null;

    // Register onBackPressed handler if provided (Android only)
    final hasOnBackPressed = options?.paywalls.onBackPressed != null;
    if (hasOnBackPressed) {
      OnBackPressedProxy.register(options!.paywalls.onBackPressed!);
    }

    // Convert SuperwallOptions to generated.PSuperwallOptions if needed
    final generatedOptions = options != null
        ? _convertToGeneratedOptions(options, hasOnBackPressed: hasOnBackPressed)
        : null;

    final completionHost =
        completion != null ? generated.PConfigureCompletionHost() : null;

    final completionProxy = completion != null
        ? ConfigureCompletionProxy.register(completion)
        : null;

    hostApi.configure(apiKey,
        purchaseController: purchaseControllerHost,
        options: generatedOptions,
        completion: completionHost);

    return _superwall;
  }

  // Helper method to convert SuperwallOptions to generated.PSuperwallOptions
  static generated.PSuperwallOptions? _convertToGeneratedOptions(
      SuperwallOptions options,
      {bool hasOnBackPressed = false}) {
    final generatedOptions = generated.PSuperwallOptions();

    generatedOptions.paywalls = _convertPaywallOptions(options.paywalls,
        hasOnBackPressed: hasOnBackPressed);

    generatedOptions.networkEnvironment =
        _convertNetworkEnvironment(options.networkEnvironment);

    // Copy primitive values
    // The deprecated isExternalDataCollectionEnabled is only sent when it was
    // set, and never alongside its replacement, eventTrackingBehavior.
    generatedOptions.eventTrackingBehavior =
        options.eventTrackingBehavior?.toPigeon();
    if (options.eventTrackingBehavior == null) {
      generatedOptions.isExternalDataCollectionEnabled =
          options.isExternalDataCollectionEnabledIfSet;
    }
    generatedOptions.storeKitVersion = options.storeKitVersion?.toPigeon();
    generatedOptions.localResources = options.localResources;
    generatedOptions.localeIdentifier = options.localeIdentifier;
    generatedOptions.isGameControllerEnabled = options.isGameControllerEnabled;
    generatedOptions.passIdentifiersToPlayStore =
        options.passIdentifiersToPlayStore;

    generatedOptions.testModeBehavior =
        _convertTestModeBehavior(options.testModeBehavior);
    generatedOptions.shouldObservePurchases = options.shouldObservePurchases;
    generatedOptions.shouldBypassAppTransactionCheck =
        options.shouldBypassAppTransactionCheck;
    generatedOptions.maxConfigRetryCount = options.maxConfigRetryCount;
    generatedOptions.useMockReviews = options.useMockReviews;
    generatedOptions.customerCenter = options.customerCenter?.toPigeon();
    generatedOptions.adConsent = options.adConsent?.toPigeon();
    generatedOptions.enableUserIdSeed = options.enableUserIdSeed;

    // Convert Logging if available
    generatedOptions.logging = _convertLogging(options.logging);

    return generatedOptions;
  }

  // Helper method to convert PaywallOptions
  static generated.PPaywallOptions _convertPaywallOptions(
      PaywallOptions options,
      {bool hasOnBackPressed = false}) {
    final generatedOptions = generated.PPaywallOptions();

    generatedOptions.isHapticFeedbackEnabled = options.isHapticFeedbackEnabled;
    generatedOptions.shouldShowPurchaseFailureAlert =
        options.shouldShowPurchaseFailureAlert;
    generatedOptions.shouldPreload = options.shouldPreload;
    generatedOptions.preloadDeviceOverrides = options.preloadDeviceOverrides
        .map((tier, value) => MapEntry(tier.toJson(), value));
    generatedOptions.automaticallyDismiss = options.automaticallyDismiss;
    generatedOptions.shouldShowWebRestorationAlert =
        options.shouldShowWebRestorationAlert;
    generatedOptions.overrideProductsByName = options.overrideProductsByName;
    generatedOptions.shouldShowWebPurchaseConfirmationAlert =
        options.shouldShowWebPurchaseConfirmationAlert;

    generatedOptions.restoreFailed = generated.PRestoreFailed()
      ..title = options.restoreFailed.title
      ..message = options.restoreFailed.message
      ..closeButtonTitle = options.restoreFailed.closeButtonTitle;

    generatedOptions.transactionBackgroundView =
        _convertTransactionBackgroundView(options.transactionBackgroundView);

    generatedOptions.presentationHost =
        _convertPresentationHost(options.presentationHost);

    final notificationPermissionsDenied = options.notificationPermissionsDenied;
    if (notificationPermissionsDenied != null) {
      generatedOptions.notificationPermissionsDenied =
          generated.PNotificationPermissionsDenied()
            ..title = notificationPermissionsDenied.title
            ..message = notificationPermissionsDenied.message
            ..actionButtonTitle = notificationPermissionsDenied.actionButtonTitle
            ..closeButtonTitle = notificationPermissionsDenied.closeButtonTitle;
    }
    generatedOptions.optimisticLoading = options.optimisticLoading;
    generatedOptions.timeoutAfterMillis = options.timeoutAfter?.inMilliseconds;

    // Set onBackPressedHost if callback is provided (Android only)
    if (hasOnBackPressed) {
      generatedOptions.onBackPressedHost = generated.POnBackPressedHost();
    }

    return generatedOptions;
  }

  // Helper method to convert PresentationHost (Android only)
  static generated.PPresentationHost _convertPresentationHost(
      PresentationHost host) {
    switch (host) {
      case PresentationHost.activity:
        return generated.PPresentationHost.activity;
      case PresentationHost.inWindow:
        return generated.PPresentationHost.inWindow;
    }
  }

  // Helper method to convert TransactionBackgroundView
  static generated.PTransactionBackgroundView _convertTransactionBackgroundView(
      TransactionBackgroundView view) {
    switch (view) {
      case TransactionBackgroundView.spinner:
        return generated.PTransactionBackgroundView.spinner;
      case TransactionBackgroundView.none:
        return generated.PTransactionBackgroundView.none;
    }
  }

  // Helper method to convert NetworkEnvironment
  static generated.PNetworkEnvironment _convertNetworkEnvironment(
      NetworkEnvironment environment) {
    switch (environment) {
      case NetworkEnvironment.release:
        return generated.PNetworkEnvironment.release;
      case NetworkEnvironment.releaseCandidate:
        return generated.PNetworkEnvironment.releaseCandidate;
      case NetworkEnvironment.developer:
        return generated.PNetworkEnvironment.developer;
    }
  }

  static generated.PTestModeBehavior _convertTestModeBehavior(
      TestModeBehavior behavior) {
    switch (behavior) {
      case TestModeBehavior.automatic:
        return generated.PTestModeBehavior.automatic;
      case TestModeBehavior.whenEnabledForUser:
        return generated.PTestModeBehavior.whenEnabledForUser;
      case TestModeBehavior.never:
        return generated.PTestModeBehavior.never;
      case TestModeBehavior.always:
        return generated.PTestModeBehavior.always;
    }
  }

  // Helper method to convert Logging object
  static generated.PLogging _convertLogging(Logging logging) {
    final generatedLogging = generated.PLogging();

    if (logging.level != null) {
      generatedLogging.level = _convertLogLevel(logging.level!);
    }

    if (logging.scopes != null && logging.scopes!.isNotEmpty) {
      generatedLogging.scopes =
          logging.scopes!.map((scope) => _convertLogScope(scope)).toList();
    }

    return generatedLogging;
  }

  // Helper method to convert LogLevel
  static generated.PLogLevel _convertLogLevel(LogLevel level) {
    switch (level) {
      case LogLevel.debug:
        return generated.PLogLevel.debug;
      case LogLevel.info:
        return generated.PLogLevel.info;
      case LogLevel.warn:
        return generated.PLogLevel.warn;
      case LogLevel.error:
        return generated.PLogLevel.error;
      case LogLevel.none:
        return generated.PLogLevel.none;
    }
  }

  // Helper method to convert LogScope
  static generated.PLogScope _convertLogScope(LogScope scope) {
    switch (scope) {
      case LogScope.localizationManager:
        return generated.PLogScope.localizationManager;
      case LogScope.bounceButton:
        return generated.PLogScope.bounceButton;
      case LogScope.coreData:
        return generated.PLogScope.coreData;
      case LogScope.configManager:
        return generated.PLogScope.configManager;
      case LogScope.identityManager:
        return generated.PLogScope.identityManager;
      case LogScope.debugManager:
        return generated.PLogScope.debugManager;
      case LogScope.debugViewController:
        return generated.PLogScope.debugViewController;
      case LogScope.localizationViewController:
        return generated.PLogScope.localizationViewController;
      case LogScope.gameControllerManager:
        return generated.PLogScope.gameControllerManager;
      case LogScope.device:
        return generated.PLogScope.device;
      case LogScope.network:
        return generated.PLogScope.network;
      case LogScope.paywallEvents:
        return generated.PLogScope.paywallEvents;
      case LogScope.productsManager:
        return generated.PLogScope.productsManager;
      case LogScope.storeKitManager:
        return generated.PLogScope.storeKitManager;
      case LogScope.placements:
        return generated.PLogScope.placements;
      case LogScope.receipts:
        return generated.PLogScope.receipts;
      case LogScope.superwallCore:
        return generated.PLogScope.superwallCore;
      case LogScope.paywallPresentation:
        return generated.PLogScope.paywallPresentation;
      case LogScope.transactions:
        return generated.PLogScope.transactions;
      case LogScope.paywallViewController:
        return generated.PLogScope.paywallViewController;
      case LogScope.cache:
        return generated.PLogScope.cache;
      case LogScope.analytics:
        return generated.PLogScope.analytics;
      case LogScope.webEntitlements:
        return generated.PLogScope.webEntitlements;
      case LogScope.grantedEntitlements:
        return generated.PLogScope.grantedEntitlements;
      case LogScope.customerCenter:
        return generated.PLogScope.customerCenter;
      case LogScope.customerInfo:
        return generated.PLogScope.customerInfo;
      case LogScope.jsEvaluator:
        return generated.PLogScope.jsEvaluator;
      case LogScope.paywallTransactions:
        return generated.PLogScope.paywallTransactions;
      case LogScope.nativePurchaseController:
        return generated.PLogScope.nativePurchaseController;
      case LogScope.deepLinks:
        return generated.PLogScope.deepLinks;
      case LogScope.billing:
        return generated.PLogScope.billing;
      case LogScope.all:
        return generated.PLogScope.all;
    }
  }

  // Helper method to convert from generated.PLogLevel to LogLevel
  static LogLevel _convertFromGeneratedLogLevel(generated.PLogLevel level) {
    switch (level) {
      case generated.PLogLevel.debug:
        return LogLevel.debug;
      case generated.PLogLevel.info:
        return LogLevel.info;
      case generated.PLogLevel.warn:
        return LogLevel.warn;
      case generated.PLogLevel.error:
        return LogLevel.error;
      case generated.PLogLevel.none:
        return LogLevel.none;
    }
  }

  // Resets the user ID, on-device paywall assignments, and stored data
  Future<void> reset() async {
    await hostApi.reset();
  }

  // Confirms all user assignments
  Future<Set<ConfirmedAssignment>> confirmAllAssignments() async {
    final assignments = await hostApi.confirmAllAssignments();
    return assignments.map((e) => ConfirmedAssignment.fromPigeon(e)).toSet();
  }

  /// Gets the assignments made so far, without confirming the rest.
  ///
  /// Unlike [confirmAllAssignments], this doesn't confirm any assignments or
  /// make a network request.
  Future<Set<ConfirmedAssignment>> getAssignments() async {
    final assignments = await hostApi.getAssignments();
    return assignments.map((e) => ConfirmedAssignment.fromPigeon(e)).toSet();
  }

  /// Fetches the Superwall configuration again.
  ///
  /// Use this to pick up changes made on the Superwall dashboard without
  /// restarting the app, for example while testing.
  Future<void> refreshConfiguration() async {
    await hostApi.refreshConfiguration();
  }

  /// Gets which events the SDK sends to Superwall's servers.
  Future<EventTrackingBehavior> getEventTrackingBehavior() async {
    return EventTrackingBehavior.fromPigeon(
        await hostApi.getEventTrackingBehavior());
  }

  /// Sets which events the SDK sends to Superwall's servers. See
  /// [SuperwallOptions.eventTrackingBehavior].
  Future<void> setEventTrackingBehavior(EventTrackingBehavior behavior) async {
    await hostApi.setEventTrackingBehavior(behavior.toPigeon());
  }

  /// Overrides the interface style paywalls are shown with. Pass `null` to
  /// follow the system's interface style.
  Future<void> setInterfaceStyle(InterfaceStyle? interfaceStyle) async {
    await hostApi.setInterfaceStyle(interfaceStyle?.toPigeon());
  }

  // Gets the log level
  Future<LogLevel> getLogLevel() async {
    final logLevelJson = await hostApi.getLogLevel();
    // Convert from JSON string to LogLevel using the extension method
    return LogLevelJson.fromJson(logLevelJson);
  }

  // Sets the log level
  Future<void> setLogLevel(LogLevel newLogLevel) async {
    // Convert LogLevel to string using the extension method
    final logLevelString = newLogLevel.toJson();
    await hostApi.setLogLevel(logLevelString);
  }

  // Gets the user attributes
  Future<Map<String, dynamic>> getUserAttributes() async {
    return await hostApi.getUserAttributes();
  }

  // Sets the user attributes. A `null` value removes the attribute.
  Future<void> setUserAttributes(Map<String, Object?> userAttributes) async {
    await hostApi.setUserAttributes(userAttributes);
  }

  /// Sets a single attribute for third-party integrations.
  ///
  /// Use this to sync user identifiers from your analytics and attribution providers
  /// with Superwall. This enables better user tracking and attribution.
  ///
  /// - Parameters:
  ///   - attribute: The [IntegrationAttribute] key specifying the integration provider.
  ///   - value: The value to associate with the attribute. Pass `null` to remove the attribute.
  ///
  /// Example:
  /// ```dart
  /// await Superwall.shared.setIntegrationAttribute(
  ///   IntegrationAttribute.mixpanelDistinctId,
  ///   'user123'
  /// );
  /// ```
  Future<void> setIntegrationAttribute(
      IntegrationAttribute attribute, String? value) async {
    await hostApi.setIntegrationAttribute(attribute.toPigeon(), value);
  }

  /// Sets multiple attributes for third-party integrations at once.
  ///
  /// Use this to sync multiple user identifiers from your analytics and attribution
  /// providers with Superwall. This enables better user tracking and attribution.
  ///
  /// - Parameter attributes: A map of [IntegrationAttribute] keys to their values.
  ///   Pass `null` as a value to remove that attribute.
  ///
  /// Example:
  /// ```dart
  /// await Superwall.shared.setIntegrationAttributes({
  ///   IntegrationAttribute.mixpanelDistinctId: 'user123',
  ///   IntegrationAttribute.amplitudeUserId: 'amp_456',
  ///   IntegrationAttribute.adjustId: null, // Remove this attribute
  /// });
  /// ```
  Future<void> setIntegrationAttributes(
      Map<IntegrationAttribute, String?> attributes) async {
    final pigeonAttributes =
        attributes.map((key, value) => MapEntry(key.toPigeon(), value));
    await hostApi.setIntegrationAttributes(pigeonAttributes);
  }

  /// Gets the attributes set for third-party integrations via
  /// [setIntegrationAttribute] and [setIntegrationAttributes], keyed by the
  /// integration's attribute name.
  Future<Map<String, String>> getIntegrationAttributes() async {
    return await hostApi.getIntegrationAttributes();
  }

  // Gets the locale identifier
  Future<String?> getLocaleIdentifier() async {
    return await hostApi.getLocaleIdentifier();
  }

  // Sets the locale identifier
  Future<void> setLocaleIdentifier(String? localeIdentifier) async {
    await hostApi.setLocaleIdentifier(localeIdentifier);
  }

  /// Gets the user's ad consent, as set via [setAdConsent] or
  /// [SuperwallOptions.adConsent]. If neither was set, this is the default
  /// (both granted), even when the SDK reports a TCF consent banner's stored
  /// answer instead.
  Future<AdConsent> getAdConsent() async {
    return AdConsent.fromPigeon(await hostApi.getAdConsent());
  }

  /// Sets the user's consent for how their data is used for advertising,
  /// which Superwall passes on with the conversions it uploads to Google Ads
  /// and Meta. Call it from your consent flow whenever the user's choice
  /// changes. See [SuperwallOptions.adConsent].
  Future<void> setAdConsent(AdConsent adConsent) async {
    await hostApi.setAdConsent(adConsent.toPigeon());
  }

  // Gets the current user's ID
  Future<String> getUserId() async {
    return await hostApi.getUserId();
  }

  // Checks if the user is logged in to Superwall
  Future<bool> getIsLoggedIn() async {
    return await hostApi.getIsLoggedIn();
  }

  // Checks if Superwall is initialized
  Future<bool> getIsInitialized() async {
    return await hostApi.getIsInitialized();
  }

  // Gets the entitlements
  Future<Entitlements> getEntitlements() async {
    final entitlements = await hostApi.getEntitlements();
    map(List<PEntitlement> entitlements) =>
        entitlements.map((e) => Entitlement.fromPigeon(e)).toSet();

    return Entitlements(
      active: map(entitlements.active),
      inactive: map(entitlements.inactive),
      all: map(entitlements.all),
      web: map(entitlements.web),
      nativeFilterCallback: (productIds) async {
        final result =
            await hostApi.getEntitlementsByProductIds(productIds.toList());
        return result.map((e) => Entitlement.fromPigeon(e)).toSet();
      },
    );
  }

  // Gets the latest customer info
  Future<CustomerInfo> getCustomerInfo() async {
    final customerInfo = await hostApi.getCustomerInfo();
    return CustomerInfo.fromPigeon(customerInfo);
  }

  /// Fetches the latest customer info from the store and Superwall, instead
  /// of returning the cached value.
  ///
  /// This fetches fresh customer info on iOS when the plugin is built with
  /// Swift Package Manager. In CocoaPods builds, and on Android, it returns
  /// the same as [getCustomerInfo].
  Future<CustomerInfo> refreshCustomerInfo() async {
    final customerInfo = await hostApi.refreshCustomerInfo();
    return CustomerInfo.fromPigeon(customerInfo);
  }

  /// iOS only. Gets the entitlements granted outside of the store, such as
  /// by your own server, set via [setGrantedEntitlements].
  ///
  /// Returns an empty set on Android.
  Future<Set<Entitlement>> getGrantedEntitlements() async {
    final entitlements = await hostApi.getGrantedEntitlements();
    return entitlements.map((e) => Entitlement.fromPigeon(e)).toSet();
  }

  /// iOS only. Sets the entitlements granted outside of the store, such as
  /// by your own server.
  ///
  /// They persist across [reset] and [identify], and each call replaces the
  /// previous set, so pass an empty set to remove them.
  ///
  /// Does nothing on Android.
  Future<void> setGrantedEntitlements(Set<Entitlement> entitlements) async {
    await hostApi
        .setGrantedEntitlements(entitlements.map((e) => e.toPigeon()).toList());
  }

  // Gets the latest PaywallInfo object
  Future<PaywallInfo?> getLatestPaywallInfo() async {
    final paywallInfo = await hostApi.getLatestPaywallInfo();
    return PaywallInfo.fromPigeon(paywallInfo);
  }

  // Gets the subscription status of the user
  Future<SubscriptionStatus> getSubscriptionStatus() async {
    final subscriptionStatus = await hostApi.getSubscriptionStatus();

    try {
      return SubscriptionStatus.createSubscriptionStatusFromPSubscriptionStatus(
          subscriptionStatus);
    } catch (e) {
      return SubscriptionStatus.unknown;
    }
  }

  // Sets the subscription status of the user
  Future<void> setSubscriptionStatus(SubscriptionStatus status) async {
    await hostApi.setSubscriptionStatus(status.toPSubscriptionStatus());
  }

  // Gets the configuration status of Superwall
  Future<ConfigurationStatus> getConfigurationStatus() async {
    final res = await hostApi.getConfigurationStatus();
    return ConfigurationStatus
        .createConfigurationStatusFromPConfigurationStatus(res);
  }

  // Checks if Superwall has finished configuring
  Future<bool> getIsConfigured() async {
    return await hostApi.getIsConfigured();
  }

  // Checks if a paywall is currently being presented
  Future<bool> getIsPaywallPresented() async {
    return await hostApi.getIsPaywallPresented();
  }

  // Preloads all paywalls
  Future<void> preloadAllPaywalls() async {
    await hostApi.preloadAllPaywalls();
  }

  // Preloads paywalls for specific placement names
  Future<void> preloadPaywallsForPlacements(Set<String> placementNames) async {
    await hostApi.preloadPaywallsForPlacements(placementNames.toList());
  }

  /// Unloads all preloaded paywalls, freeing the memory they use.
  ///
  /// An unloaded paywall loads again the next time it's preloaded or
  /// presented. A paywall that's on screen stays loaded. While
  /// [PaywallOptions.shouldPreload] is `true`, the SDK loads paywalls again the
  /// next time it preloads by itself, such as when the config refreshes or
  /// after [reset].
  ///
  /// iOS only. Does nothing on Android.
  Future<void> unloadAllPaywalls() async {
    await hostApi.unloadAllPaywalls();
  }

  /// Unloads the preloaded paywalls of the given placements, freeing the memory
  /// they use.
  ///
  /// A paywall is unloaded even if another placement also shows it, so to swap
  /// one set of paywalls for another, unload the old placements and then
  /// preload the new ones. A paywall that's on screen stays loaded. See
  /// [unloadAllPaywalls] for how this interacts with
  /// [PaywallOptions.shouldPreload].
  ///
  /// iOS only. Does nothing on Android.
  Future<void> unloadPaywallsForPlacements(Set<String> placementNames) async {
    await hostApi.unloadPaywallsForPlacements(placementNames.toList());
  }

  // Handles deep links for paywall previews
  Future<bool> handleDeepLink(Uri url) async {
    return await hostApi.handleDeepLink(url.toString());
  }

  // Toggles the paywall loading spinner
  Future<void> togglePaywallSpinner(bool isHidden) async {
    await hostApi.togglePaywallSpinner(isHidden);
  }

  // Dismisses the presented paywall, if one exists
  Future<void> dismiss() async {
    await hostApi.dismiss();
  }

  // Registers a placement to access a feature, potentially showing a paywall
  Future<void> registerPlacement(String placement,
      {Map<String, Object>? params,
      PaywallPresentationHandler? handler,
      Function? feature}) async {
    final handlerProxy = handler != null
        ? PaywallPresentationHandlerProxy.register(handler, hostId: placement)
        : null;

    final handlerHost = handler != null
        ? generated.PPaywallPresentationHandlerHost(hostId: placement)
        : null;
    final featureBlockHost = feature != null
        ? generated.PFeatureHandlerHost(hostId: "${placement}handler")
        : null;
    final featureBlock = feature != null
        ? FeatureBlockProxy.register(feature, hostId: placement)
        : null;

    await hostApi.registerPlacement(placement,
        params: params,
        handler: handler != null ? handlerHost : null,
        feature: feature != null ? featureBlockHost : null);
  }

  Future<RestorationResult> restorePurchases() async {
    final result = await hostApi.restorePurchases();
    return RestorationResult.fromPRestorationResult(result);
  }

  // Identifies a user with the given ID and options
  Future<void> identify(String userId, [IdentityOptions? options]) async {
    generated.PIdentityOptions? generatedOptions;

    if (options != null) {
      generatedOptions = generated.PIdentityOptions(
          restorePaywallAssignments: options.restorePaywallAssignments);
    }

    await hostApi.identify(userId, generatedOptions);
  }

  Future<Map<String, Object>> getDeviceAttributes() async {
    return await hostApi.getDeviceAttributes();
  }

  void setDelegate(SuperwallDelegate? delegate) async {
    if (delegate == null) {
      await hostApi.setDelegate(false);
      return;
    }
    final middleman = SuperwallDelegateHost(delegate);
    generated.PSuperwallDelegateGenerated.setUp(middleman);
    await hostApi.setDelegate(true);
  }

  Stream<SubscriptionStatus>? _subscriptionStatusStream;

  Stream<SubscriptionStatus> get subscriptionStatus {
    // Only initialize the stream if it hasn't been initialized yet
    _subscriptionStatusStream ??= generated.streamSubscriptionStatus().map(
        (e) =>
            SubscriptionStatus.createSubscriptionStatusFromPSubscriptionStatus(
                e));
    return _subscriptionStatusStream!.asBroadcastStream();
  }

  Stream<CustomerInfo>? _customerInfoStream;

  Stream<CustomerInfo> get customerInfoStream {
    // Only initialize the stream if it hasn't been initialized yet
    _customerInfoStream ??= generated
        .streamCustomerInfo()
        .map((e) => CustomerInfo.fromPigeon(e));
    return _customerInfoStream!;
  }

  Future<PresentationResult> getPresentationResult(String placement,
      {Map<String, Object>? params}) async {
    final result = await hostApi.getPresentationResult(placement, params);
    return PresentationResult.fromPigeon(result);
  }

  Future<String> consume(String purchaseToken) async {
    return await hostApi.consume(purchaseToken);
  }

  /// Fetches the [StoreProduct]s for the given product identifiers.
  ///
  /// Products are returned in the order requested. Identifiers the store
  /// doesn't recognize are omitted from the result.
  Future<List<StoreProduct>> getProducts(List<String> productIds) async {
    final products = await hostApi.getProducts(productIds);
    return products.map(StoreProduct.fromPigeon).toList();
  }

  /// Purchases the product with the given identifier outside of a paywall.
  ///
  /// The purchase goes through Superwall, which uses your [PurchaseController]
  /// if one was provided when configuring, and returns the resulting
  /// [PurchaseResult]. If the product can't be found or the purchase fails,
  /// a [PurchaseResultFailed] with the error is returned.
  ///
  /// On iOS, this returns [PurchaseResultCancelled] when
  /// `SuperwallOptions.shouldObservePurchases` is enabled, matching the native SDK.
  Future<PurchaseResult> purchase(String productId) async {
    final result = await hostApi.purchase(productId);
    return PurchaseResult.fromPPurchaseResult(result);
  }

  /// Android only. Returns the one-time (in-app) products the user currently
  /// owns in the `PURCHASED` state, as reported by Google Play Billing.
  ///
  /// Use this to find consumables that still need to be granted, then call
  /// [consume] with each [OwnedInAppPurchase.purchaseToken] once the benefit
  /// has been granted.
  ///
  /// Throws an [UnsupportedError] on other platforms.
  Future<List<OwnedInAppPurchase>> queryInAppPurchases() async {
    if (defaultTargetPlatform != TargetPlatform.android) {
      throw UnsupportedError('queryInAppPurchases is only available on Android.');
    }
    final purchases = await hostApi.queryInAppPurchases();
    return purchases.map(OwnedInAppPurchase.fromPigeon).toList();
  }

  /// Presents the Customer Center, a self-service screen where users can
  /// view and restore their purchases, manage, cancel or change a
  /// subscription, request a refund, manage a web subscription and contact
  /// support. Available on Android and iOS.
  ///
  /// Only one Customer Center can be presented at a time; calling this while
  /// one is already presented does nothing.
  ///
  /// - [configuration] overrides [SuperwallOptions.customerCenter] for this
  ///   presentation. `null` uses the configured value.
  /// - [delegate] receives Customer Center events while it's presented.
  /// - [onDismiss] is called after the Customer Center is dismissed, or if it
  ///   couldn't be presented.
  ///
  /// The returned future completes once presentation has been requested, not
  /// when the Customer Center is dismissed.
  ///
  /// Throws an [UnsupportedError] on other platforms.
  Future<void> presentCustomerCenter({
    CustomerCenterConfiguration? configuration,
    CustomerCenterDelegate? delegate,
    void Function()? onDismiss,
  }) async {
    if (!_supportsCustomerCenter) {
      throw UnsupportedError(
          'presentCustomerCenter is only available on Android and iOS.');
    }
    final hostId = CustomerCenterDelegateProxy.register(delegate, onDismiss);
    await hostApi.presentCustomerCenter(configuration?.toPigeon(),
        generated.PCustomerCenterDelegateHost(hostId: hostId));
  }

  /// Dismisses a Customer Center presented via [presentCustomerCenter]. Does
  /// nothing if none is presented. The returned future completes once it has
  /// been dismissed.
  ///
  /// Throws an [UnsupportedError] on platforms other than Android and iOS.
  Future<void> dismissCustomerCenter() async {
    if (!_supportsCustomerCenter) {
      throw UnsupportedError(
          'dismissCustomerCenter is only available on Android and iOS.');
    }
    await hostApi.dismissCustomerCenter();
  }

  bool get _supportsCustomerCenter =>
      defaultTargetPlatform == TargetPlatform.android ||
      defaultTargetPlatform == TargetPlatform.iOS;

  /// Passes the device's push token to Superwall, so it can send push
  /// notifications to the user. Call it whenever the token changes; an
  /// unchanged token isn't sent again.
  ///
  /// On Android, pass the Firebase Cloud Messaging token.
  ///
  /// On iOS, pass the APNs device token as a hex string, such as the one
  /// `FirebaseMessaging.instance.getAPNSToken()` returns (not the FCM token).
  /// A token that isn't valid hex is ignored. The SDK doesn't ask for
  /// notification permission or register for remote notifications itself.
  /// iOS needs the plugin to be built with Swift Package Manager; it does
  /// nothing in CocoaPods builds.
  Future<void> setPushToken(String token) async {
    await hostApi.setPushToken(token);
  }

  /// Opts the device out of push notifications sent by Superwall. The choice
  /// is remembered until [optInToNotifications] is called. It doesn't change
  /// the system's notification permission.
  ///
  /// On iOS, it needs the plugin to be built with Swift Package Manager and
  /// does nothing in CocoaPods builds.
  Future<void> optOutOfNotifications() async {
    await hostApi.optOutOfNotifications();
  }

  /// Opts the device back in to push notifications sent by Superwall, after
  /// [optOutOfNotifications]. Devices are opted in by default.
  ///
  /// On iOS, it needs the plugin to be built with Swift Package Manager and
  /// does nothing in CocoaPods builds.
  Future<void> optInToNotifications() async {
    await hostApi.optInToNotifications();
  }

  /// Android only. Tells Superwall that the user opened a push notification.
  /// Pass the notification's data payload as [data]; payloads that didn't
  /// come from Superwall are ignored.
  ///
  /// Does nothing on iOS, where the native SDK only counts opens from the
  /// `UNNotificationResponse` passed to
  /// `userNotificationCenter(_:didReceive:)`. To count them, call
  /// `Superwall.handleNotificationResponse(_:)` from your app's native
  /// notification center delegate.
  Future<void> handleNotificationOpen(Map<String, String> data) async {
    await hostApi.handleNotificationOpen(data);
  }

  /// Android only. Shows an alert over the presented paywall.
  ///
  /// Completes with `true` when the action button was tapped and `false`
  /// when the alert was closed. Completes with `false` on iOS, where no
  /// alert is shown.
  Future<bool> showAlert({
    String? title,
    String? message,
    String? actionTitle,
    String? closeActionTitle,
  }) async {
    return await hostApi.showAlert(
        title, message, actionTitle, closeActionTitle);
  }

  /// Android only. Opens the page where the user restores their web
  /// purchases.
  ///
  /// Does nothing on iOS.
  Future<void> openRestoreOnWeb() async {
    await hostApi.openRestoreOnWeb();
  }

  /// Android only. Gets the ID that purchases are attributed to in Google
  /// Play.
  ///
  /// Returns `null` on iOS.
  Future<String?> getExternalAccountId() async {
    return await hostApi.getExternalAccountId();
  }

  /// Cancels the local notifications Superwall scheduled, such as free trial
  /// reminders.
  Future<void> cancelAllScheduledNotifications() async {
    await hostApi.cancelAllScheduledNotifications();
  }

  // Set override products by name globally across all paywalls
  set overrideProductsByName(Map<String, String>? overrideProducts) {
    hostApi.setOverrideProductsByName(overrideProducts);
  }

  // Get the current override products by name
  Future<Map<String, String>?> getOverrideProductsByName() async {
    return await hostApi.getOverrideProductsByName();
  }
}
