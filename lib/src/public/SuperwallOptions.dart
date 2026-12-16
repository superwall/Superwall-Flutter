import 'package:superwallkit_flutter/superwallkit_flutter.dart';

/// Options for configuring Superwall, including paywall presentation and appearance.
class SuperwallOptions {
  /// Configures the appearance and behaviour of paywalls.
  PaywallOptions paywalls = PaywallOptions();

  /// Determines which network environment your SDK should use.
  /// Defaults to NetworkEnvironment.release. You should under no circumstance
  /// change this unless you received the go-ahead from the Superwall team.
  NetworkEnvironment networkEnvironment = NetworkEnvironment.release;

  /// Enables the sending of non-Superwall tracked events and properties
  /// back to the Superwall servers.
  /// Defaults to `true`.
  ///
  /// It's ignored when [eventTrackingBehavior] is set.
  @Deprecated('Use eventTrackingBehavior instead')
  bool get isExternalDataCollectionEnabled =>
      _isExternalDataCollectionEnabled ?? true;

  @Deprecated('Use eventTrackingBehavior instead')
  set isExternalDataCollectionEnabled(bool value) =>
      _isExternalDataCollectionEnabled = value;

  // `null` until it's set, so that it's only sent to the native SDK when it
  // was set.
  bool? _isExternalDataCollectionEnabled;

  /// Which events the SDK sends to Superwall's servers.
  ///
  /// `null` (the default) uses the native SDK's default,
  /// [EventTrackingBehavior.all]. Replaces [isExternalDataCollectionEnabled],
  /// which is ignored when this is set.
  ///
  /// You can also change it at runtime via
  /// `Superwall.shared.setEventTrackingBehavior()`.
  EventTrackingBehavior? eventTrackingBehavior;

  /// The StoreKit version the SDK uses. `null` (the default) uses the native
  /// SDK's default, which is [StoreKitVersion.storeKit2] unless the app's
  /// `Info.plist` sets `SKIncludeConsumableInAppPurchaseHistory` and it's
  /// running on an OS older than iOS 18.
  /// iOS only.
  StoreKitVersion? storeKitVersion;

  /// Local files that paywalls can load instead of downloading them, keyed
  /// by the resource ID set in the paywall editor. Each value is a file path
  /// or a `file://` or `content://` URI.
  Map<String, String>? localResources;

  /// Sets the device locale identifier to use when evaluating rules.
  String? localeIdentifier;

  /// Forwards events from the game controller to the paywall.
  /// Defaults to `false`.
  bool isGameControllerEnabled = false;

  /// The log scope and level to print to the console.
  Logging logging = Logging();

  /// Enables passing identifier to the Play Store as AccountId's. Defaults to `false`.
  bool passIdentifiersToPlayStore = false;

  /// Controls when the SDK enters test mode. Defaults to `TestModeBehavior.automatic`.
  TestModeBehavior testModeBehavior = TestModeBehavior.automatic;

  /// Observe purchases made outside of Superwall. When true, Superwall will observe
  /// StoreKit/Play Store transactions and report them. Defaults to `false`.
  bool shouldObservePurchases = false;

  /// Disables the app transaction check on SDK launch. Defaults to `false`.
  /// iOS only.
  bool shouldBypassAppTransactionCheck = false;

  /// Number of times the SDK will attempt to get the Superwall configuration after
  /// a network failure before it times out. Defaults to 6.
  ///
  /// Lower it if you want `register`'s `onError` handler to be called sooner
  /// when the configuration can't be fetched.
  int maxConfigRetryCount = 6;

  /// Enable mock review functionality. Defaults to `false`.
  /// Android only.
  bool useMockReviews = false;

  /// Configures the Customer Center presented via
  /// `Superwall.shared.presentCustomerCenter()`. `null` (the default) uses
  /// [CustomerCenterConfiguration.defaultConfiguration].
  CustomerCenterConfiguration? customerCenter;

  /// The user's consent for how their data is used for advertising, which
  /// Superwall passes on with the conversions it uploads to Google Ads and
  /// Meta.
  ///
  /// `null` (the default) leaves it unset: the SDK then uses the consent
  /// stored by an IAB TCF consent banner when GDPR applies, and otherwise
  /// defaults to granted. Apps with users in the EEA, UK or Switzerland that
  /// don't use a TCF banner should set it from their consent flow. Where the
  /// values came from is reported in the `adConsentSource` device attribute
  /// (`developer`, `tcf` or `default`).
  ///
  /// Both are reported as denied while event tracking is off. On iOS,
  /// personalization is also reported as denied when the user has denied App
  /// Tracking Transparency or it's restricted, unless you set this yourself.
  ///
  /// You can also change it at runtime via `Superwall.shared.setAdConsent()`.
  AdConsent? adConsent;

  /// Derives `user.seed` from the ID passed to `Superwall.shared.identify()`.
  /// Defaults to `false`.
  ///
  /// When `false`, the seed is only derived from the user ID if Superwall has
  /// turned this on for your app. ID-derived seeds are numbers from 0 to 99,
  /// and the same ID always gets the same seed. Anonymous users keep their
  /// random seed until identified, and users who are already identified keep
  /// their current seed. The same ID gets the same seed on Android and iOS.
  ///
  /// On iOS this needs Swift Package Manager; CocoaPods builds ignore it.
  bool enableUserIdSeed = false;
}

/// Internal access to [SuperwallOptions] for the SDK. Not exported.
extension SuperwallOptionsInternal on SuperwallOptions {
  /// The value [SuperwallOptions.isExternalDataCollectionEnabled] was set to,
  /// or `null` if it was never set.
  bool? get isExternalDataCollectionEnabledIfSet =>
      _isExternalDataCollectionEnabled;
}

extension SuperwallOptionsJson on SuperwallOptions {
  Map<dynamic, dynamic> toJson() {
    return {
      'paywalls': paywalls.toJson(),
      'networkEnvironment': networkEnvironment.toJson(),
      'isExternalDataCollectionEnabled':
          _isExternalDataCollectionEnabled ?? true,
      'eventTrackingBehavior': eventTrackingBehavior?.toJson(),
      'storeKitVersion': storeKitVersion?.toJson(),
      'localResources': localResources,
      'localeIdentifier': localeIdentifier,
      'isGameControllerEnabled': isGameControllerEnabled,
      'logging': logging.toJson(),
      'passIdentifiersToPlayStore': passIdentifiersToPlayStore,
      'testModeBehavior': testModeBehavior.toJson(),
      'shouldObservePurchases': shouldObservePurchases,
      'shouldBypassAppTransactionCheck': shouldBypassAppTransactionCheck,
      'maxConfigRetryCount': maxConfigRetryCount,
      'useMockReviews': useMockReviews,
      'enableUserIdSeed': enableUserIdSeed,
    };
  }
}

/// Controls when the SDK enters test mode.
enum TestModeBehavior {
  /// Test mode is automatically determined based on server configuration.
  automatic,

  /// Test mode is enabled only when the server enables it for the user.
  whenEnabledForUser,

  /// Test mode is never activated, regardless of configuration.
  never,

  /// Test mode is always activated, regardless of configuration.
  always,
}

extension TestModeBehaviorJson on TestModeBehavior {
  String toJson() {
    switch (this) {
      case TestModeBehavior.automatic:
        return 'automatic';
      case TestModeBehavior.whenEnabledForUser:
        return 'whenEnabledForUser';
      case TestModeBehavior.never:
        return 'never';
      case TestModeBehavior.always:
        return 'always';
    }
  }
}

/// The different network environments that the SDK should use.
/// Only use this enum to set `networkEnvironment` if told so explicitly
/// by the Superwall team.
enum NetworkEnvironment {
  /// Default: Uses the standard latest environment.
  release,

  /// **WARNING**: Uses a release candidate environment. This is not meant
  /// for a production environment.
  releaseCandidate,

  /// **WARNING**: Uses the nightly build environment. This is not meant for
  /// a production environment.
  developer,
}

extension NetworkEnvironmentJson on NetworkEnvironment {
  String toJson() {
    switch (this) {
      case NetworkEnvironment.release:
        return 'release';
      case NetworkEnvironment.releaseCandidate:
        return 'releaseCandidate';
      case NetworkEnvironment.developer:
        return 'developer';
    }
  }
}

/// Configuration for printing to the console.
class Logging {
  /// Defines the minimum log level to print to the console. Defaults to `info`.
  LogLevel level = LogLevel.info;

  /// Defines the scope of logs to print to the console. Defaults to .all.
  Set<LogScope> scopes = {LogScope.all};

  void handleLogRecord(LogLevel level, String message,
      [Object? error, StackTrace? trace]) {
    if (level.index < this.level.index) {
      return;
    }

    // ignore: avoid_print
    print('[$level] $message');
    if (error != null) {
      // ignore: avoid_print
      print(error);
    }
    if (trace != null) {
      // ignore: avoid_print
      print(trace);
    }
  }

  void debug(String message, [Object? error, StackTrace? trace]) =>
      handleLogRecord(LogLevel.debug, message, error, trace);
  void info(String message, [Object? error, StackTrace? trace]) =>
      handleLogRecord(LogLevel.info, message, error, trace);
  void warn(String message, [Object? error, StackTrace? trace]) =>
      handleLogRecord(LogLevel.warn, message, error, trace);
  void error(String message, [Object? error, StackTrace? trace]) =>
      handleLogRecord(LogLevel.error, message, error, trace);
}

extension LoggingJson on Logging {
  Map<dynamic, dynamic> toJson() {
    return {
      'level': level.toJson(),
      'scopes': scopes.map((scope) => scope.toJson()).toList(),
    };
  }
}
