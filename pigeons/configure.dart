import 'package:pigeon/pigeon.dart';

@ConfigurePigeon(PigeonOptions(
  dartOut: 'lib/src/generated/superwallhost.g.dart',
  dartOptions: DartOptions(),
  kotlinOut:
      'android/src/main/kotlin/com/superwall/superwallkit_flutter/SuperwallHostGenerated.g.kt',
  kotlinOptions: KotlinOptions(),
  dartPackageName: 'superwallkit_flutter',
  swiftOut:
      'ios/superwallkit_flutter/Sources/superwallkit_flutter/SuperwallHostGenerated.swift',
  swiftOptions: SwiftOptions(),
))

// ============= CLASSES, ENUMS, DATA MODELS =============

sealed class PRedemptionResult {
  PRedemptionResult();
}

class PSuccessRedemptionResult extends PRedemptionResult {
  String code;
  PRedemptionInfo redemptionInfo;

  PSuccessRedemptionResult({
    required this.code,
    required this.redemptionInfo,
  });
}

class PErrorRedemptionResult extends PRedemptionResult {
  String code;
  PErrorInfo error;

  PErrorRedemptionResult({
    required this.code,
    required this.error,
  });
}

class PErrorInfo {
  String message;
  PErrorInfo(this.message);
}

class PExpiredCodeRedemptionResult extends PRedemptionResult {
  String code;
  PExpiredCodeInfo info;

  PExpiredCodeRedemptionResult({
    required this.code,
    required this.info,
  });
}

/// Info about the expired code.
class PExpiredCodeInfo {
  /// A boolean indicating whether the redemption email has been resent.
  bool resent;

  /// An optional String indicating the obfuscated email address that the
  /// redemption email was sent to.
  String? obfuscatedEmail;

  PExpiredCodeInfo({
    required this.resent,
    this.obfuscatedEmail,
  });
}

class PInvalidCodeRedemptionResult extends PRedemptionResult {
  String code;
  PInvalidCodeRedemptionResult(this.code);
}

class PExpiredSubscriptionCode extends PRedemptionResult {
  String code;
  PRedemptionInfo redemptionInfo;
  PExpiredSubscriptionCode(this.code, this.redemptionInfo);
}

/// Information about the redemption.
class PRedemptionInfo {
  /// The ownership of the code.
  final POwnership ownership;

  /// Info about the purchaser.
  final PPurchaserInfo purchaserInfo;

  /// Info about the paywall the purchase was made from.
  final PRedemptionPaywallInfo? paywallInfo;

  /// The entitlements array.
  final List<PEntitlement> entitlements;

  /// The user attributes saved with the purchase. iOS only.
  final Map<String, Object>? userAttributes;

  PRedemptionInfo({
    required this.ownership,
    required this.purchaserInfo,
    this.paywallInfo,
    required this.entitlements,
    this.userAttributes,
  });
}

/// Enum specifying code ownership.
sealed class POwnership {
  const POwnership();
}

class PAppUserOwnership extends POwnership {
  final String appUserId;
  const PAppUserOwnership(this.appUserId);
}

class PDeviceOwnership extends POwnership {
  final String deviceId;
  const PDeviceOwnership(this.deviceId);
}

/// Info about the purchaser.
class PPurchaserInfo {
  /// The app user ID of the purchaser.
  final String appUserId;

  /// The email address of the purchaser.
  final String? email;

  /// The identifiers of the store that was purchased from.
  final PStoreIdentifiers storeIdentifiers;

  PPurchaserInfo({
    required this.appUserId,
    this.email,
    required this.storeIdentifiers,
  });
}

/// Identifiers of the store that was purchased from.
sealed class PStoreIdentifiers {
  const PStoreIdentifiers();
}

/// Stripe purchase store identifiers.
class PStripeStoreIdentifiers extends PStoreIdentifiers {
  final String customerId;
  final List<String> subscriptionIds;

  const PStripeStoreIdentifiers({
    required this.customerId,
    required this.subscriptionIds,
  });
}

/// Stripe purchase store identifiers.
class PPaddleStoreIdentifiers extends PStoreIdentifiers {
  final String customerId;
  final List<String> subscriptionIds;

  const PPaddleStoreIdentifiers({
    required this.customerId,
    required this.subscriptionIds,
  });
}

/// Unknown purchase store identifiers.
class PUnknownStoreIdentifiers extends PStoreIdentifiers {
  final String store;
  final Map<String, Object> additionalInfo;

  const PUnknownStoreIdentifiers({
    required this.store,
    required this.additionalInfo,
  });
}

/// Info about the paywall the purchase was made from.
class PRedemptionPaywallInfo {
  /// The identifier of the paywall.
  final String identifier;

  /// The name of the placement.
  final String placementName;

  /// The params of the placement.
  final Map<String, Object> placementParams;

  /// The ID of the paywall variant.
  final String variantId;

  /// The ID of the experiment that the paywall belongs to.
  final String experimentId;

  /// The identifier of the product that was purchased.
  final String? productIdentifier;

  /// The product that was purchased, with its pricing details.
  final PRedemptionPaywallProduct? product;

  PRedemptionPaywallInfo({
    required this.identifier,
    required this.placementName,
    required this.placementParams,
    required this.variantId,
    required this.experimentId,
    this.productIdentifier,
    this.product,
  });
}

/// The product purchased from a paywall during a web checkout.
class PRedemptionPaywallProduct {
  String identifier;
  String languageCode;
  String locale;
  String currencyCode;
  String currencySymbol;
  String period;
  String periodly;
  String localizedPeriod;
  String periodAlt;
  int periodDays;
  int periodWeeks;
  int periodMonths;
  int periodYears;
  double rawPrice;
  String price;
  String dailyPrice;
  String weeklyPrice;
  String monthlyPrice;
  String yearlyPrice;
  double rawTrialPeriodPrice;
  String trialPeriodPrice;
  String trialPeriodDailyPrice;
  String trialPeriodWeeklyPrice;
  String trialPeriodMonthlyPrice;
  String trialPeriodYearlyPrice;
  int trialPeriodDays;
  int trialPeriodWeeks;
  int trialPeriodMonths;
  int trialPeriodYears;
  String trialPeriodText;
  String trialPeriodEndDate;

  PRedemptionPaywallProduct(
      this.identifier,
      this.languageCode,
      this.locale,
      this.currencyCode,
      this.currencySymbol,
      this.period,
      this.periodly,
      this.localizedPeriod,
      this.periodAlt,
      this.periodDays,
      this.periodWeeks,
      this.periodMonths,
      this.periodYears,
      this.rawPrice,
      this.price,
      this.dailyPrice,
      this.weeklyPrice,
      this.monthlyPrice,
      this.yearlyPrice,
      this.rawTrialPeriodPrice,
      this.trialPeriodPrice,
      this.trialPeriodDailyPrice,
      this.trialPeriodWeeklyPrice,
      this.trialPeriodMonthlyPrice,
      this.trialPeriodYearlyPrice,
      this.trialPeriodDays,
      this.trialPeriodWeeks,
      this.trialPeriodMonths,
      this.trialPeriodYears,
      this.trialPeriodText,
      this.trialPeriodEndDate);
}

/// Controls when the SDK enters test mode.
enum PTestModeBehavior {
  /// Test mode is automatically determined based on server configuration.
  automatic,

  /// Test mode is enabled only when the server enables it for the user.
  whenEnabledForUser,

  /// Test mode is never activated, regardless of configuration.
  never,

  /// Test mode is always activated, regardless of configuration.
  always,
}

/// Which events the SDK sends to Superwall's servers.
enum PEventTrackingBehavior {
  /// All events are tracked.
  all,

  /// Only the events Superwall needs to work are tracked.
  superwallOnly,

  /// No events are tracked.
  none,
}

/// The StoreKit version the SDK uses. iOS only.
enum PStoreKitVersion { storeKit1, storeKit2 }

/// Overrides the interface style paywalls are shown with.
enum PInterfaceStyle { light, dark }

// Options for configuring Superwall
class PSuperwallOptions {
  PPaywallOptions? paywalls;
  PNetworkEnvironment? networkEnvironment;
  bool? isExternalDataCollectionEnabled;
  String? localeIdentifier;
  bool? isGameControllerEnabled;
  bool? enableExperimentalDeviceVariables;
  PLogging? logging;
  bool? passIdentifiersToPlayStore;

  /// Controls when the SDK enters test mode. Defaults to `automatic`.
  PTestModeBehavior? testModeBehavior;

  /// Observe purchases made outside of Superwall. Defaults to `false`.
  bool? shouldObservePurchases;

  /// Disables the app transaction check on SDK launch. Defaults to `false`.
  /// iOS only.
  bool? shouldBypassAppTransactionCheck;

  /// Number of times the SDK will attempt to get configuration after
  /// a network failure before timing out. Defaults to 6.
  int? maxConfigRetryCount;

  /// Enable mock review functionality. Defaults to `false`.
  /// Android only.
  bool? useMockReviews;

  /// Configures the Customer Center. `null` uses the native default.
  PCustomerCenterConfiguration? customerCenter;

  /// The user's ad consent. `null` leaves it unset, so the native SDK falls
  /// back to a TCF banner's stored consent or the default.
  PAdConsent? adConsent;

  /// Which events the SDK sends to Superwall. `null` uses the native
  /// default (`all`). Replaces [isExternalDataCollectionEnabled].
  PEventTrackingBehavior? eventTrackingBehavior;

  /// The StoreKit version the SDK uses. `null` uses the native default.
  /// iOS only.
  PStoreKitVersion? storeKitVersion;

  /// Local files paywalls can load instead of downloading them, keyed by
  /// the resource ID set in the paywall editor. Each value is a file path
  /// or a `file://` or `content://` URI.
  Map<String, String>? localResources;

  /// Derives `user.seed` from the ID passed to `identify`. Defaults to
  /// `false`. On iOS this needs Swift Package Manager.
  bool? enableUserIdSeed;
}

/// Whether a user has granted or denied consent for an advertising purpose.
enum PAdConsentStatus { granted, denied }

/// A user's consent for how their data is used for advertising.
class PAdConsent {
  PAdConsentStatus adUserData;
  PAdConsentStatus adPersonalization;
  PAdConsent(this.adUserData, this.adPersonalization);
}

// PaywallInfo class for getting latest paywall info
class PPaywallInfo {
  PPaywallInfo({
    this.identifier,
    this.name,
    this.experiment,
    this.productIds,
    this.products,
    this.url,
    this.presentedByPlacementWithName,
    this.presentedByPlacementWithId,
    this.presentedByPlacementAt,
    this.presentedBy,
    this.presentationSourceType,
    this.responseLoadStartTime,
    this.responseLoadCompleteTime,
    this.responseLoadFailTime,
    this.responseLoadDuration,
    this.webViewLoadStartTime,
    this.webViewLoadCompleteTime,
    this.webViewLoadFailTime,
    this.webViewLoadDuration,
    this.productsLoadStartTime,
    this.productsLoadCompleteTime,
    this.productsLoadFailTime,
    this.productsLoadDuration,
    this.paywalljsVersion,
    this.isFreeTrialAvailable,
    this.featureGatingBehavior,
    this.closeReason,
    this.localNotifications,
    this.computedPropertyRequests,
    this.surveys,
    this.state,
    this.cacheKey,
    this.buildId,
    this.shimmerLoadStartTime,
    this.shimmerLoadCompleteTime,
    this.presentation,
    this.isScrollEnabled,
    this.presentationId,
    this.isLocal,
    this.introOfferEligibility,
  });

  String? identifier;
  String? name;
  PExperiment? experiment;
  List<String>? productIds;
  List<PProduct>? products;
  String? url;
  String? presentedByPlacementWithName;
  String? presentedByPlacementWithId;
  String? presentedByPlacementAt;
  String? presentedBy;
  String? presentationSourceType;
  String? responseLoadStartTime;
  String? responseLoadCompleteTime;
  String? responseLoadFailTime;
  double? responseLoadDuration;
  String? webViewLoadStartTime;
  String? webViewLoadCompleteTime;
  String? webViewLoadFailTime;
  double? webViewLoadDuration;
  String? productsLoadStartTime;
  String? productsLoadCompleteTime;
  String? productsLoadFailTime;
  double? productsLoadDuration;
  String? paywalljsVersion;
  bool? isFreeTrialAvailable;
  PFeatureGatingBehavior? featureGatingBehavior;
  PPaywallCloseReason? closeReason;
  List<PLocalNotification>? localNotifications;
  List<PComputedPropertyRequest>? computedPropertyRequests;
  List<PSurvey>? surveys;

  /// The current state of the paywall as key-value pairs.
  Map<String, Object>? state;

  /// The key the paywall is cached under.
  String? cacheKey;

  /// The build ID of the Superwall configuration.
  String? buildId;

  /// An ISO date string of when the shimmer view started showing.
  String? shimmerLoadStartTime;

  /// An ISO date string of when the shimmer view stopped showing.
  String? shimmerLoadCompleteTime;

  /// How the paywall is presented.
  PPaywallPresentationInfo? presentation;

  /// Whether scrolling is enabled in the paywall's webview.
  bool? isScrollEnabled;

  /// Identifies one presentation of the paywall.
  String? presentationId;

  /// Whether the paywall was loaded from local resources. iOS only.
  bool? isLocal;

  /// How intro offer eligibility is decided for the paywall. iOS only.
  PIntroOfferEligibility? introOfferEligibility;
}

/// The presentation style of a paywall.
enum PPaywallPresentationStyle {
  modal,
  fullscreen,
  fullscreenNoAnimation,
  push,
  drawer,
  popup,
  none,
}

/// How a paywall is presented.
class PPaywallPresentationInfo {
  PPaywallPresentationStyle style;

  /// The delay before the paywall is presented, in milliseconds.
  int delay;

  /// The height of a `drawer` or `popup`.
  double? height;

  /// The width of a `popup`.
  double? width;

  /// The corner radius of a `drawer` or `popup`.
  double? cornerRadius;

  PPaywallPresentationInfo(
      this.style, this.delay, this.height, this.width, this.cornerRadius);
}

/// How intro offer eligibility is decided for a paywall. iOS only.
enum PIntroOfferEligibility { eligible, ineligible, automatic }

// Product class for paywall products
class PProduct {
  String? id;
  String? name;
  List<PEntitlement>? entitlements;

  /// The store the product belongs to.
  PProductStore? store;

  PProduct({
    this.id,
    this.name,
    this.entitlements,
    this.store,
  });
}

// FeatureGatingBehavior class
enum PFeatureGatingBehavior {
  gated,
  nonGated,
}

// PaywallCloseReason class
enum PPaywallCloseReason {
  /// The paywall was closed by system logic, either after a purchase, because
  /// a deeplink was presented, close button pressed, etc.
  systemLogic,

  /// The paywall was automatically closed because another paywall will show.
  ///
  /// This prevents ``Superwall/register(placement:params:handler:feature:)`` `feature`
  /// block from executing on dismiss of the paywall, because another paywall is set to show
  forNextPaywall,

  /// The paywall was closed because the webview couldn't be loaded.
  ///
  /// If this happens for a gated paywall, the ``PaywallPresentationHandler/onError(_:)``
  /// handler will be called. If it's for a non-gated paywall, the feature block will be called.
  webViewFailedToLoad,

  /// The paywall was closed because the user tapped the close button or dragged to dismiss.
  manualClose,

  /// The paywall hasn't been closed yet.
  none;
}

// LocalNotification class
class PLocalNotification {
  String id;
  PLocalNotificationType type;
  String title;
  String? subtitle;
  String body;
  int delay;

  PLocalNotification({
    this.id = 0,
    required this.type,
    required this.title,
    this.subtitle,
    required this.body,
    required this.delay,
  });
}

enum PLocalNotificationType {
  trialStarted,
  unsupported,
}

// ComputedPropertyRequest class
class PComputedPropertyRequest {
  final PComputedPropertyRequestType type;
  final String eventName;

  PComputedPropertyRequest({
    required this.type,
    required this.eventName,
  });
}

enum PComputedPropertyRequestType {
  minutesSince,
  hoursSince,
  daysSince,
  monthsSince,
  yearsSince,
  placementsInHour,
  placementsInDay,
  placementsInWeek,
  placementsInMonth,
  placementsSinceInstall,
}

// Survey class
class PSurvey {
  String id;
  String assignmentKey;
  String title;
  String message;
  List<PSurveyOption> options;
  PSurveyShowCondition presentationCondition;
  double presentationProbability;
  bool includeOtherOption;
  bool includeCloseOption;

  PSurvey({
    required this.id,
    required this.assignmentKey,
    required this.title,
    required this.message,
    required this.options,
    required this.presentationCondition,
    required this.presentationProbability,
    required this.includeOtherOption,
    required this.includeCloseOption,
  });
}

enum PSurveyShowCondition {
  onManualClose,
  onPurchase,
}

// SurveyOption class
class PSurveyOption {
  String? id;
  String? text;

  PSurveyOption({
    this.id,
    this.text,
  });
}

sealed class PPurchaseResult {
  PPurchaseResult();
}

class PPurchaseCancelled extends PPurchaseResult {
  bool? ignore;
  PPurchaseCancelled(this.ignore);
}

class PPurchasePurchased extends PPurchaseResult {
  bool? ignore;
  PPurchasePurchased(this.ignore);
}

class PPurchasePending extends PPurchaseResult {
  bool? ignore;
  PPurchasePending(this.ignore);
}

class PPurchaseFailed extends PPurchaseResult {
  String? error;
  PPurchaseFailed(this.error);
}

sealed class PRestorationResult {
  PRestorationResult();
}

class PRestorationRestored extends PRestorationResult {
  bool? ignore;
  PRestorationRestored(this.ignore);
}

class PRestorationFailed extends PRestorationResult {
  String? error;
  PRestorationFailed(this.error);
}

sealed class PRestoreType {
  PRestoreType();
}

class PViaPurchase extends PRestoreType {
  PStoreTransaction? storeTransaction;
  PViaPurchase(this.storeTransaction);
}

class PViaRestore extends PRestoreType {
  bool? ignore;
  PViaRestore(this.ignore);
}

class PRestoreFailed {
  // The title of the alert presented to the user when restoring a transaction
  // fails.
  String? title;

  // Defines the message of the alert presented to the user when restoring a
  // transaction fails.
  String? message;

  // Defines the title of the close button in the alert presented to the user.
  String? closeButtonTitle;
}

class PLogging {
  PLogLevel? level;
  List<PLogScope>? scopes;
}

enum PStoreTransactionState {
  purchasing,
  purchased,
  failed,
  restored,
  deferred,
}

/// The payment of a transaction.
class PStorePayment {
  String productIdentifier;
  int quantity;
  String? discountIdentifier;
  PStorePayment(this.productIdentifier, this.quantity, this.discountIdentifier);
}

class PStoreTransaction {
  String configRequestId;
  String appSessionId;
  String? transactionDate;
  String originalTransactionIdentifier;
  String? storeTransactionId;
  String? originalTransactionDate;
  String? webOrderLineItemID;
  String? appBundleId;
  String? subscriptionGroupId;
  bool? isUpgraded;
  String? expirationDate;
  String? offerId;
  String? revocationDate;
  PStoreTransactionState? state;
  PStorePayment? payment;
  String? appAccountToken;

  /// The Google Play purchase token. Android only.
  String? purchaseToken;

  /// The Google Play purchase signature. Android only.
  String? signature;

  PStoreTransaction(
      this.configRequestId,
      this.appSessionId,
      this.transactionDate,
      this.originalTransactionIdentifier,
      this.storeTransactionId,
      this.originalTransactionDate,
      this.webOrderLineItemID,
      this.appBundleId,
      this.subscriptionGroupId,
      this.isUpgraded,
      this.expirationDate,
      this.offerId,
      this.revocationDate);
}

enum PSubscriptionPeriodUnit { day, week, month, year }

/// The length of a subscription period.
class PSubscriptionPeriod {
  int value;
  PSubscriptionPeriodUnit unit;
  PSubscriptionPeriod(this.value, this.unit);
}

/// How an App Store subscription is billed. iOS only.
enum PBillingPlanType { upFront, monthly }

/// How the price of a discount is charged. iOS only.
enum PStoreProductDiscountPaymentMode { payAsYouGo, payUpFront, freeTrial }

/// The kind of discount. iOS only.
enum PStoreProductDiscountType { introductory, promotional }

/// An introductory or promotional offer of a product. iOS only.
class PStoreProductDiscount {
  String? offerIdentifier;
  String? currencyCode;
  double price;
  String localizedPriceString;
  PStoreProductDiscountPaymentMode paymentMode;
  PSubscriptionPeriod subscriptionPeriod;
  int numberOfPeriods;
  PStoreProductDiscountType type;

  PStoreProductDiscount(
      this.offerIdentifier,
      this.currencyCode,
      this.price,
      this.localizedPriceString,
      this.paymentMode,
      this.subscriptionPeriod,
      this.numberOfPeriods,
      this.type);
}

class PStoreProduct {
  List<PEntitlement> entitlements;
  String productIdentifier;
  String? subscriptionGroupIdentifier;
  Map<String, String> attributes;
  String localizedPrice;
  String localizedSubscriptionPeriod;
  String period;
  String periodly;
  int periodWeeks;
  String periodWeeksString;
  int periodMonths;
  String periodMonthsString;
  int periodYears;
  String periodYearsString;
  int periodDays;
  String periodDaysString;
  String dailyPrice;
  String weeklyPrice;
  String monthlyPrice;
  String yearlyPrice;
  bool hasFreeTrial;
  String? trialPeriodEndDate;
  String trialPeriodEndDateString;
  String localizedTrialPeriodPrice;
  double trialPeriodPrice;
  int trialPeriodDays;
  String trialPeriodDaysString;
  int trialPeriodWeeks;
  String trialPeriodWeeksString;
  int trialPeriodMonths;
  String trialPeriodMonthsString;
  int trialPeriodYears;
  String trialPeriodYearsString;
  String trialPeriodText;
  String locale;
  String? languageCode;
  String? currencySymbol;
  String? currencyCode;
  bool isFamilyShareable;
  String? regionCode;
  double price;
  PSubscriptionPeriod? subscriptionPeriod;

  /// The product identifier including base plan and offer. Android only.
  String? fullIdentifier;

  /// The Google Play product type, `subs` or `inapp`. Android only.
  String? productType;

  /// The country code of the user's storefront. Android only.
  String? storeFrontCountryCode;

  /// Whether this is a custom store product, bought through your own
  /// checkout. Android only.
  bool? isCustomProduct;

  /// The transaction ID the SDK made for a custom store product purchase.
  /// On iOS this needs SDK 4.19.0, which is only used when the plugin is
  /// built with Swift Package Manager.
  String? customTransactionId;

  /// The introductory offer of the product. iOS only.
  PStoreProductDiscount? introductoryDiscount;

  /// The promotional and introductory offers of the product. iOS only.
  List<PStoreProductDiscount>? discounts;

  /// The billing plan the product is bought with. iOS only.
  PBillingPlanType? billingPlanType;

  /// Whether the product's billing plan is available on this device.
  /// iOS only.
  bool? isBillingPlanAvailable;

  PStoreProduct(
      this.entitlements,
      this.productIdentifier,
      this.subscriptionGroupIdentifier,
      this.attributes,
      this.localizedPrice,
      this.localizedSubscriptionPeriod,
      this.period,
      this.periodly,
      this.periodWeeks,
      this.periodWeeksString,
      this.periodMonths,
      this.periodMonthsString,
      this.periodYears,
      this.periodYearsString,
      this.periodDays,
      this.periodDaysString,
      this.dailyPrice,
      this.weeklyPrice,
      this.monthlyPrice,
      this.yearlyPrice,
      this.hasFreeTrial,
      this.trialPeriodEndDate,
      this.trialPeriodEndDateString,
      this.localizedTrialPeriodPrice,
      this.trialPeriodPrice,
      this.trialPeriodDays,
      this.trialPeriodDaysString,
      this.trialPeriodWeeks,
      this.trialPeriodWeeksString,
      this.trialPeriodMonths,
      this.trialPeriodMonthsString,
      this.trialPeriodYears,
      this.trialPeriodYearsString,
      this.trialPeriodText,
      this.locale,
      this.languageCode,
      this.currencyCode,
      this.currencySymbol,
      this.isFamilyShareable,
      this.regionCode,
      this.price);
}

// A one-time (INAPP) Google Play purchase that is currently owned by the user.
class POwnedInAppPurchase {
  List<String> productIds;
  String purchaseToken;
  String? orderId;
  int purchaseTime;
  int quantity;
  bool isAcknowledged;

  POwnedInAppPurchase(this.productIds, this.purchaseToken, this.orderId,
      this.purchaseTime, this.quantity, this.isAcknowledged);
}

class PPaywallOptions {
  bool? isHapticFeedbackEnabled;
  PRestoreFailed? restoreFailed;
  bool? shouldShowPurchaseFailureAlert;
  bool? shouldPreload;
  bool? automaticallyDismiss;
  bool? shouldShowWebRestorationAlert;
  PTransactionBackgroundView? transactionBackgroundView;
  Map<String, String>? overrideProductsByName;
  bool? shouldShowWebPurchaseConfirmationAlert;
  POnBackPressedHost? onBackPressedHost;

  /// Android only. Per-device-tier overrides for [shouldPreload].
  /// Keys are raw `DeviceTier` values (e.g. `ultra_low`, `low`, `mid`,
  /// `high`, `ultra_high`, `unknown`).
  Map<String, bool>? preloadDeviceOverrides;

  /// Android only. Where presented paywalls are hosted.
  PPresentationHost? presentationHost;

  /// iOS only. The alert shown when a paywall asks for notification
  /// permissions the user has denied. `null` shows no alert.
  PNotificationPermissionsDenied? notificationPermissionsDenied;

  /// Android only. Shows the paywall before its products have loaded.
  bool? optimisticLoading;

  /// Android only. How long to wait for a paywall to load before the
  /// presentation fails, in milliseconds. `null` waits without limit.
  int? timeoutAfterMillis;
}

class PNotificationPermissionsDenied {
  String? title;
  String? message;
  String? actionButtonTitle;
  String? closeButtonTitle;
}

class POnBackPressedHost {
  // The hostId is unused since only one can exist here at a time
  String? hostId;
}

class PPurchaseControllerHost {
  // The hostId is unused since only one can exist here at a time
  String? hostId;
}

class PConfigureCompletionHost {
  // The hostId is unused since only one can exist here at a time
  String? hostId;
}

class PPaywallPresentationHandlerHost {
  // The hostId is used here to identify the flutter handler based on the id
  String? hostId;
}

class PFeatureHandlerHost {
  // The hostId is used here to identify the flutter handler based on the id
  String? hostId;
}

// ============= CUSTOMER CENTER TYPES =============

/// How a URL path in the Customer Center opens.
enum PCustomerCenterOpenMethod { inApp, external }

/// Outcome of a refund request made from the Customer Center.
enum PCustomerCenterRefundStatus { success, userCancelled, error }

sealed class PCustomerCenterPathType {
  PCustomerCenterPathType();
}

class PCustomerCenterRestorePathType extends PCustomerCenterPathType {
  bool? ignore;
  PCustomerCenterRestorePathType(this.ignore);
}

class PCustomerCenterManageSubscriptionPathType
    extends PCustomerCenterPathType {
  bool? ignore;
  PCustomerCenterManageSubscriptionPathType(this.ignore);
}

class PCustomerCenterRefundPathType extends PCustomerCenterPathType {
  int? windowMillis;
  PCustomerCenterRefundPathType(this.windowMillis);
}

class PCustomerCenterChangePlanPathType extends PCustomerCenterPathType {
  List<String>? productIds;
  PCustomerCenterChangePlanPathType(this.productIds);
}

class PCustomerCenterContactSupportPathType extends PCustomerCenterPathType {
  bool? ignore;
  PCustomerCenterContactSupportPathType(this.ignore);
}

class PCustomerCenterUrlPathType extends PCustomerCenterPathType {
  String url;
  PCustomerCenterOpenMethod openMethod;
  PCustomerCenterUrlPathType(this.url, this.openMethod);
}

class PCustomerCenterCustomPathType extends PCustomerCenterPathType {
  String identifier;
  PCustomerCenterCustomPathType(this.identifier);
}

class PCustomerCenterSurveyOption {
  String id;
  String? title;
  PCustomerCenterSurveyOption(this.id, this.title);
}

class PCustomerCenterSurvey {
  String id;
  String? title;
  List<PCustomerCenterSurveyOption> options;
  PCustomerCenterSurvey(this.id, this.title, this.options);
}

class PCustomerCenterPath {
  PCustomerCenterPathType type;
  String? title;
  PCustomerCenterSurvey? survey;

  /// `null` uses the native default ID for [type].
  String? id;
  PCustomerCenterPath(this.type, this.title, this.survey, this.id);
}

class PCustomerCenterScreen {
  String? title;
  String? subtitle;
  List<PCustomerCenterPath> paths;
  PCustomerCenterScreen(this.title, this.subtitle, this.paths);
}

class PCustomerCenterSupport {
  String? email;
  String? latestAppVersion;
  bool warnsAboutUpdates;
  String? webManagementUrl;

  /// Whether to look the latest version up from the App Store when
  /// [latestAppVersion] isn't set. iOS only.
  bool checksAppStoreForUpdates;
  PCustomerCenterSupport(this.email, this.latestAppVersion,
      this.warnsAboutUpdates, this.webManagementUrl,
      this.checksAppStoreForUpdates);
}

class PCustomerCenterColorPair {
  String light;
  String dark;
  PCustomerCenterColorPair(this.light, this.dark);
}

class PCustomerCenterConfiguration {
  PCustomerCenterScreen managementScreen;
  PCustomerCenterScreen noPurchasesScreen;
  PCustomerCenterSupport support;
  PCustomerCenterColorPair? accent;
  bool showsAccountDetails;
  bool warnsAboutDuplicateSubscriptions;
  PCustomerCenterConfiguration(
      this.managementScreen,
      this.noPurchasesScreen,
      this.support,
      this.accent,
      this.showsAccountDetails,
      this.warnsAboutDuplicateSubscriptions);
}

/// An action the user selected in the Customer Center.
sealed class PCustomerCenterAction {
  PCustomerCenterAction();
}

class PCustomerCenterRestoreAction extends PCustomerCenterAction {
  bool? ignore;
  PCustomerCenterRestoreAction(this.ignore);
}

class PCustomerCenterManageSubscriptionAction extends PCustomerCenterAction {
  bool? ignore;
  PCustomerCenterManageSubscriptionAction(this.ignore);
}

class PCustomerCenterRefundAction extends PCustomerCenterAction {
  bool? ignore;
  PCustomerCenterRefundAction(this.ignore);
}

class PCustomerCenterChangePlanAction extends PCustomerCenterAction {
  bool? ignore;
  PCustomerCenterChangePlanAction(this.ignore);
}

class PCustomerCenterContactSupportAction extends PCustomerCenterAction {
  bool? ignore;
  PCustomerCenterContactSupportAction(this.ignore);
}

class PCustomerCenterUrlAction extends PCustomerCenterAction {
  String url;
  PCustomerCenterUrlAction(this.url);
}

class PCustomerCenterCustomAction extends PCustomerCenterAction {
  String identifier;
  PCustomerCenterCustomAction(this.identifier);
}

/// The purchase a Customer Center action applies to.
class PCustomerCenterPurchase {
  String? productId;
  PProductStore store;
  List<PEntitlement> entitlements;
  PSubscriptionTransaction? subscription;
  PNonSubscriptionTransaction? nonSubscription;
  PCustomerCenterPurchase(this.productId, this.store, this.entitlements,
      this.subscription, this.nonSubscription);
}

class PCustomerCenterDelegateHost {
  // The hostId identifies the Flutter delegate for one presentation
  String? hostId;
}

// ============= CUSTOM CALLBACK TYPES =============

/// Represents a custom callback request from the paywall.
class PCustomCallback {
  /// The name of the callback being requested.
  final String name;

  /// Optional key-value pairs passed from the paywall.
  final Map<String, Object>? variables;

  PCustomCallback({
    required this.name,
    this.variables,
  });
}

/// The result status of a custom callback.
enum PCustomCallbackResultStatus {
  success,
  failure,
}

/// The result to return from a custom callback handler.
class PCustomCallbackResult {
  /// Whether the callback succeeded or failed.
  final PCustomCallbackResultStatus status;

  /// Optional key-value pairs to return to the paywall.
  final Map<String, Object>? data;

  PCustomCallbackResult({
    required this.status,
    this.data,
  });
}

// ============= CUSTOMER INFO TYPES =============

/// An enum specifying the store from which a product or entitlement originated.
enum PProductStore {
  appStore,
  stripe,
  paddle,
  playStore,
  superwall,
  other,
  custom,
}

/// An enum specifying the entitlement type.
enum PEntitlementType {
  serviceLevel,
}

/// The state of a subscription.
enum PLatestSubscriptionState {
  inGracePeriod,
  subscribed,
  expired,
  inBillingRetryPeriod,
  revoked,
}

/// The offer type for a subscription.
enum PLatestSubscriptionOfferType {
  trial,
  code,
  promotional,
  winback,
}

/// Attributes for third-party integrations with Superwall.
enum PIntegrationAttribute {
  /// The unique Adjust identifier for the user.
  adjustId,

  /// The Amplitude device identifier.
  amplitudeDeviceId,

  /// The Amplitude user identifier.
  amplitudeUserId,

  /// The unique Appsflyer identifier for the user.
  appsflyerId,

  /// The Braze `alias_name` in User Alias Object.
  brazeAliasName,

  /// The Braze `alias_label` in User Alias Object.
  brazeAliasLabel,

  /// The OneSignal Player identifier for the user.
  onesignalId,

  /// The Facebook Anonymous identifier for the user.
  fbAnonId,

  /// The Firebase instance identifier.
  firebaseAppInstanceId,

  /// The Iterable identifier for the user.
  iterableUserId,

  /// The Iterable campaign identifier.
  iterableCampaignId,

  /// The Iterable template identifier.
  iterableTemplateId,

  /// The Mixpanel user identifier.
  mixpanelDistinctId,

  /// The unique mParticle user identifier (mpid).
  mparticleId,

  /// The CleverTap user identifier.
  clevertapId,

  /// The Airship channel identifier for the user.
  airshipChannelId,

  /// The unique Kochava device identifier.
  kochavaDeviceId,

  /// The Tenjin identifier.
  tenjinId,

  /// The PostHog User identifier.
  posthogUserId,

  /// The Customer.io person's identifier (`id`).
  customerioId,

  /// The Appstack identifier.
  appstackId,

  /// The Airbridge Device ID, from `Airbridge.fetchDeviceUUID`.
  airbridgeId,

  /// The Firebase installation identifier. iOS only.
  firebaseInstallationId,

  /// The Singular device identifier.
  singularDeviceId,

  /// The Meta identifier. Android only.
  meta,

  /// The Amplitude identifier. Android only.
  amplitude,

  /// The Mixpanel identifier. Android only.
  mixpanel,

  /// The Google Ads identifier. Android only.
  googleAds,

  /// The Google App Set identifier. Android only.
  googleAppSetId,

  /// A custom attribution identifier. Android only.
  custom,
}

/// A subscription transaction.
class PSubscriptionTransaction {
  /// The unique identifier for the transaction.
  final String transactionId;

  /// The product identifier of the subscription.
  final String productId;

  /// The date that the store charged the user's account (milliseconds since epoch).
  final int purchaseDate;

  /// Indicates whether the subscription will renew.
  final bool willRenew;

  /// Indicates whether the transaction has been revoked.
  final bool isRevoked;

  /// Indicates whether the subscription is in a billing grace period state.
  final bool isInGracePeriod;

  /// Indicates whether the subscription is in a billing retry period state.
  final bool isInBillingRetryPeriod;

  /// Indicates whether the subscription is active.
  final bool isActive;

  /// The date that the subscription expires (milliseconds since epoch), null if non-renewing.
  final int? expirationDate;

  /// The type of offer that applies to the subscription transaction.
  final PLatestSubscriptionOfferType? offerType;

  /// The subscription group identifier.
  final String? subscriptionGroupId;

  /// The store from which this transaction originated.
  final PProductStore? store;

  PSubscriptionTransaction({
    required this.transactionId,
    required this.productId,
    required this.purchaseDate,
    required this.willRenew,
    required this.isRevoked,
    required this.isInGracePeriod,
    required this.isInBillingRetryPeriod,
    required this.isActive,
    this.expirationDate,
    this.offerType,
    this.subscriptionGroupId,
    this.store,
  });
}

/// A non-subscription transaction (consumable or non-consumable).
class PNonSubscriptionTransaction {
  /// The unique identifier for the transaction.
  final String transactionId;

  /// The product identifier of the in-app purchase.
  final String productId;

  /// The date that the store charged the user's account (milliseconds since epoch).
  final int purchaseDate;

  /// Indicates whether it's a consumable in-app purchase.
  final bool isConsumable;

  /// Indicates whether the transaction has been revoked.
  final bool isRevoked;

  /// The store from which this transaction originated.
  final PProductStore? store;

  PNonSubscriptionTransaction({
    required this.transactionId,
    required this.productId,
    required this.purchaseDate,
    required this.isConsumable,
    required this.isRevoked,
    this.store,
  });
}

/// An entitlement that represents a subscription tier in your app.
class PEntitlement {
  /// The identifier for the entitlement.
  final String id;

  /// The type of entitlement.
  final PEntitlementType type;

  /// Indicates whether there is any active, non-revoked transaction for this entitlement.
  final bool isActive;

  /// All product identifiers that map to the entitlement.
  final List<String> productIds;

  /// The product identifier of the latest transaction to unlock this entitlement.
  final String? latestProductId;

  /// The store from which this entitlement was granted.
  final PProductStore? store;

  /// The purchase date of the first transaction that unlocked this entitlement (milliseconds since epoch).
  final int? startsAt;

  /// The date that the entitlement was last renewed (milliseconds since epoch).
  final int? renewedAt;

  /// The expiry date of the last transaction that unlocked this entitlement (milliseconds since epoch).
  final int? expiresAt;

  /// Indicates whether the entitlement is active for a lifetime due to a non-consumable purchase.
  final bool? isLifetime;

  /// Indicates whether the last subscription transaction will auto renew.
  final bool? willRenew;

  /// The state of the last subscription transaction.
  final PLatestSubscriptionState? state;

  /// The type of offer that applies to the last subscription transaction.
  final PLatestSubscriptionOfferType? offerType;

  /// Indicates whether the last transaction was revoked.
  final bool? isRevoked;

  /// The date the last subscription transaction renews (milliseconds since epoch).
  final int? renewsAt;

  /// Indicates whether the last subscription transaction is in a billing grace period.
  final bool? isInGracePeriod;

  PEntitlement({
    required this.id,
    required this.type,
    required this.isActive,
    required this.productIds,
    this.latestProductId,
    this.store,
    this.startsAt,
    this.renewedAt,
    this.expiresAt,
    this.isLifetime,
    this.willRenew,
    this.state,
    this.offerType,
    this.isRevoked,
    this.renewsAt,
    this.isInGracePeriod,
  });
}

/// Contains the latest subscription and entitlement info about the customer.
class PCustomerInfo {
  /// The subscription transactions the user has made.
  final List<PSubscriptionTransaction> subscriptions;

  /// The non-subscription transactions the user has made.
  final List<PNonSubscriptionTransaction> nonSubscriptions;

  /// All entitlements available to the user.
  final List<PEntitlement> entitlements;

  /// The ID of the user.
  final String userId;

  PCustomerInfo({
    required this.subscriptions,
    required this.nonSubscriptions,
    required this.entitlements,
    required this.userId,
  });
}

class PEntitlements {
  List<PEntitlement> active;
  List<PEntitlement> inactive;
  List<PEntitlement> all;
  List<PEntitlement> web;

  PEntitlements(this.active, this.inactive, this.all, this.web);
}

sealed class PSubscriptionStatus {
  PSubscriptionStatus();
}

class PActive extends PSubscriptionStatus {
  final List<PEntitlement> entitlements;
  PActive(this.entitlements);
}

// Pigeon has issues generating empty sealed classes, so we need to use a bool.
// It is irrelevant and here just to satisfy pigeon.
class PInactive extends PSubscriptionStatus {
  bool? ignore;
  PInactive(this.ignore);
}

class PUnknown extends PSubscriptionStatus {
  bool? ignore;
  PUnknown(this.ignore);
}

// SuperwallEventInfo class for event handling
class PSuperwallEventInfo {
  PEventType eventType;
  Map<String, Object>? params;
  String? placementName;
  Map<String, Object>? deviceAttributes;
  String? deepLinkUrl;
  PTriggerResult? result;
  PPaywallInfo? paywallInfo;
  PStoreTransaction? transaction;
  PStoreProduct? product;
  String? error;
  String? triggeredPlacementName;
  int? attempt;
  String? name;
  PSurvey? survey;
  PSurveyOption? selectedOption;
  String? customResponse;
  PPaywallPresentationRequestStatusType? status;
  PPaywallPresentationRequestStatusReason? reason;
  PRestoreType? restoreType;
  Map<String, Object>? userAttributes;
  String? token;
  Map<String, Object>? userEnrichment;
  Map<String, Object>? deviceEnrichment;
  String? message;
  Map<String, Object>? integrationAttributes;
  int? reviewRequestedCount;
  List<String>? missingProductIdentifiers;
  PPageViewData? pageViewData;
  String? permissionName;
  String? paywallIdentifier;
  int? paywallCount;

  /// The kind of transaction that completed. iOS only.
  PTransactionType? transactionType;

  /// The result of an install attribution match, for `attributionMatch`.
  PAttributionMatchInfo? attributionMatchInfo;

  /// The Customer Center action, for `customerCenterAction` and
  /// `customerCenterSurveyResponse`.
  PCustomerCenterAction? customerCenterAction;

  /// The ID of the Customer Center path the user selected.
  String? customerCenterPathId;

  /// The ID of the product a Customer Center event is about.
  String? customerCenterProductId;

  /// The ID of the Customer Center survey that was answered.
  String? customerCenterSurveyId;

  /// The ID of the option selected in a Customer Center survey.
  String? customerCenterSurveyOptionId;

  /// The outcome of a refund request made from the Customer Center.
  PCustomerCenterRefundStatus? customerCenterRefundStatus;

  /// The Customer Center screen that opened.
  PCustomerCenterScreenType? customerCenterScreen;

  /// How the Customer Center was presented. iOS only.
  PCustomerCenterPresentationStyle? customerCenterPresentationStyle;

  /// The customer info before a `customerInfoDidChange` event. Android only.
  PCustomerInfo? fromCustomerInfo;

  /// The customer info after a `customerInfoDidChange` event. Android only.
  PCustomerInfo? toCustomerInfo;

  /// The URL of the resource that failed to load, for
  /// `paywallResourceLoadFail`. Android only.
  String? resourceUrl;

  /// How long the shimmer view was shown, in milliseconds, for
  /// `shimmerViewComplete`. Android only.
  double? shimmerDuration;

  PSuperwallEventInfo(
      {required this.eventType,
      this.params,
      this.placementName,
      this.deviceAttributes,
      this.deepLinkUrl,
      this.result,
      this.paywallInfo,
      this.transaction,
      this.product,
      this.error,
      this.triggeredPlacementName,
      this.attempt,
      this.name,
      this.survey,
      this.selectedOption,
      this.customResponse,
      this.status,
      this.reason,
      this.restoreType,
      this.userAttributes,
      this.token,
      this.userEnrichment,
      this.deviceEnrichment,
      this.message,
      this.integrationAttributes,
      this.reviewRequestedCount,
      this.missingProductIdentifiers,
      this.pageViewData,
      this.permissionName,
      this.paywallIdentifier,
      this.paywallCount,
      this.transactionType,
      this.attributionMatchInfo,
      this.customerCenterAction,
      this.customerCenterPathId,
      this.customerCenterProductId,
      this.customerCenterSurveyId,
      this.customerCenterSurveyOptionId,
      this.customerCenterRefundStatus,
      this.customerCenterScreen,
      this.customerCenterPresentationStyle,
      this.fromCustomerInfo,
      this.toCustomerInfo,
      this.resourceUrl,
      this.shimmerDuration});
}

/// The Customer Center screen that was opened.
enum PCustomerCenterScreenType { management, noPurchases }

/// How the Customer Center was presented.
enum PCustomerCenterPresentationStyle { sheet, embedded }

/// The result of matching an install to the ad click that led to it.
class PAttributionMatchInfo {
  /// The provider that made the match, such as `mmp` or `apple_search_ads`.
  String provider;
  bool matched;
  String? source;

  /// `high`, `medium` or `low`.
  String? confidence;
  double? matchScore;
  String? reason;

  PAttributionMatchInfo(this.provider, this.matched, this.source,
      this.confidence, this.matchScore, this.reason);
}

/// The kind of transaction that completed.
enum PTransactionType {
  nonRecurringProductPurchase,
  freeTrialStart,
  subscriptionStart,
}

/// Describes a page view in a multi-page paywall.
class PPageViewData {
  String pageNodeId;
  int flowPosition;
  String pageName;
  String navigationNodeId;
  String? previousPageNodeId;
  int? previousFlowPosition;
  String navigationType;
  int? timeOnPreviousPageMs;

  PPageViewData(
      this.pageNodeId,
      this.flowPosition,
      this.pageName,
      this.navigationNodeId,
      this.previousPageNodeId,
      this.previousFlowPosition,
      this.navigationType,
      this.timeOnPreviousPageMs);
}

// Enums
enum PNetworkEnvironment {
  // Default: Uses the standard latest environment.
  release,

  // **WARNING**: Uses a release candidate environment. This is not meant
  // for a production environment.
  releaseCandidate,

  // **WARNING**: Uses the nightly build environment. This is not meant for
  // a production environment.
  developer,
}

enum PLogLevel { debug, info, warn, error, none }

enum PTransactionBackgroundView {
  spinner,
  none,
}

enum PPresentationHost {
  activity,
  inWindow,
}

enum PLogScope {
  localizationManager,
  bounceButton,
  coreData,
  configManager,
  identityManager,
  debugManager,
  debugViewController,
  localizationViewController,
  gameControllerManager,
  device,
  network,
  paywallEvents,
  productsManager,
  storeKitManager,
  placements,
  receipts,
  superwallCore,
  paywallPresentation,
  transactions,
  paywallViewController,
  cache,
  analytics,
  webEntitlements,
  grantedEntitlements,
  customerCenter,
  customerInfo,
  jsEvaluator,
  paywallTransactions,
  nativePurchaseController,
  deepLinks,
  billing,
  all
}

enum PConfigurationStatus { pending, configured, failed }

// Event type enum for SuperwallEventInfo
enum PEventType {
  firstSeen,
  appOpen,
  appLaunch,
  identityAlias,
  appInstall,
  restoreStart,
  restoreComplete,
  restoreFail,
  sessionStart,
  deviceAttributes,
  subscriptionStatusDidChange,
  appClose,
  deepLink,
  triggerFire,
  paywallOpen,
  paywallClose,
  paywallDecline,
  transactionStart,
  transactionFail,
  transactionAbandon,
  transactionComplete,
  subscriptionStart,
  freeTrialStart,
  transactionRestore,
  transactionTimeout,
  userAttributes,
  nonRecurringProductPurchase,
  paywallResponseLoadStart,
  paywallResponseLoadNotFound,
  paywallResponseLoadFail,
  paywallResponseLoadComplete,
  paywallWebviewLoadStart,
  paywallWebviewLoadFail,
  paywallWebviewLoadComplete,
  paywallWebviewLoadTimeout,
  paywallWebviewLoadFallback,
  paywallProductsLoadRetry,
  paywallProductsLoadStart,
  paywallProductsLoadFail,
  paywallProductsLoadComplete,
  paywallPreloadStart,
  paywallPreloadComplete,
  paywallResourceLoadFail,
  surveyResponse,
  paywallPresentationRequest,
  touchesBegan,
  surveyClose,
  reset,
  configRefresh,
  customPlacement,
  configAttributes,
  confirmAllAssignments,
  configFail,
  adServicesTokenRequestStart,
  adServicesTokenRequestFail,
  adServicesTokenRequestComplete,
  shimmerViewStart,
  shimmerViewComplete,
  redemptionStart,
  redemptionComplete,
  redemptionFail,
  enrichmentStart,
  enrichmentComplete,
  enrichmentFail,
  networkDecodingFail,
  paywallWebviewProcessTerminated,
  paywallProductsLoadMissingProducts,
  customerInfoDidChange,
  integrationAttributes,
  reviewRequested,
  permissionRequested,
  permissionGranted,
  permissionDenied,
  customerCenterOpen,
  customerCenterClose,
  customerCenterAction,
  customerCenterSurveyResponse,
  customerCenterRefundRequest,
  teleportOpen,
  teleportReturn,
  attributionMatch,
  reviewGranted,
  reviewDenied,
  stripeCheckoutStart,
  stripeCheckoutSubmit,
  stripeCheckoutComplete,
  stripeCheckoutFail,
  testModeModalOpen,
  testModeModalClose,
  paywallPageView,
  experimentAssignments
}

// SubscriptionStatus enum
enum PSubscriptionStatusType { active, inactive, unknown }

// PaywallPresentationRequestStatus
enum PPaywallPresentationRequestStatusType {
  presentation,
  noPresentation,
  timeout
}

sealed class PPaywallPresentationRequestStatusReason {
  PPaywallPresentationRequestStatusReason();
}

class PStatusReasonDebuggerPresented
    extends PPaywallPresentationRequestStatusReason {
  bool? ignore;
  PStatusReasonDebuggerPresented(this.ignore);
}

class PStatusReasonPaywallAlreadyPresented
    extends PPaywallPresentationRequestStatusReason {
  bool? ignore;
  PStatusReasonPaywallAlreadyPresented(this.ignore);
}

class PStatusReasonHoldout extends PPaywallPresentationRequestStatusReason {
  PExperiment experiment;
  PStatusReasonHoldout(this.experiment);
}

class PStatusReasonNoAudienceMatch
    extends PPaywallPresentationRequestStatusReason {
  bool? ignore;
  PStatusReasonNoAudienceMatch(this.ignore);
}

class PStatusReasonPlacementNotFound
    extends PPaywallPresentationRequestStatusReason {
  bool? ignore;
  PStatusReasonPlacementNotFound(this.ignore);
}

class PStatusReasonNoPaywallVc extends PPaywallPresentationRequestStatusReason {
  bool? ignore;
  PStatusReasonNoPaywallVc(this.ignore);
}

class PStatusReasonNoPresenter extends PPaywallPresentationRequestStatusReason {
  bool? ignore;
  PStatusReasonNoPresenter(this.ignore);
}

class PStatusReasonNoConfig extends PPaywallPresentationRequestStatusReason {
  bool? ignore;
  PStatusReasonNoConfig(this.ignore);
}

class PStatusReasonSubsStatusTimeout
    extends PPaywallPresentationRequestStatusReason {
  bool? ignore;
  PStatusReasonSubsStatusTimeout(this.ignore);
}

class PIdentityOptions {
  bool? restorePaywallAssignments;
}

// Experiment and ConfirmedAssignment classes
class PExperiment {
  PExperiment({
    required this.id,
    required this.groupId,
    required this.variant,
  });

  String id;
  String groupId;
  PVariant variant;
}

// TriggerResult sealed class and related types
sealed class PTriggerResult {
  PTriggerResult();
}

class PPlacementNotFoundTriggerResult extends PTriggerResult {
  bool? ignore;
  PPlacementNotFoundTriggerResult(this.ignore);
}

class PNoAudienceMatchTriggerResult extends PTriggerResult {
  bool? ignore;
  PNoAudienceMatchTriggerResult(this.ignore);
}

class PPaywallTriggerResult extends PTriggerResult {
  PExperiment experiment;
  PPaywallTriggerResult({required this.experiment});
}

class PHoldoutTriggerResult extends PTriggerResult {
  PExperiment experiment;
  PHoldoutTriggerResult({required this.experiment});
}

class PErrorTriggerResult extends PTriggerResult {
  String error;
  PErrorTriggerResult({required this.error});
}

class PVariant {
  PVariant({
    required this.id,
    required this.type,
    this.paywallId,
  });

  String id;
  PVariantType type;
  String? paywallId;
}

enum PVariantType {
  treatment,
  holdout,
}

class PConfirmedAssignment {
  PConfirmedAssignment({
    required this.experimentId,
    required this.variant,
  });

  String experimentId;
  PVariant variant;
}

enum PPaywallSkippedReason {
  holdout,
  noAudienceMatch,
  placementNotFound,

  /// The user is already subscribed. Android only.
  userIsSubscribed,
}

sealed class PPaywallResult {
  PPaywallResult();
}

class PPurchasedPaywallResult extends PPaywallResult {
  String productId;
  PPurchasedPaywallResult({required this.productId});
}

class PDeclinedPaywallResult extends PPaywallResult {
  bool? ignore;
  PDeclinedPaywallResult(this.ignore);
}

class PRestoredPaywallResult extends PPaywallResult {
  bool? ignore;
  PRestoredPaywallResult(this.ignore);
}

sealed class PPresentationResult {
  PPresentationResult();
}

class PPlacementNotFoundPresentationResult extends PPresentationResult {
  bool? ignore;
  PPlacementNotFoundPresentationResult(this.ignore);
}

class PNoAudienceMatchPresentationResult extends PPresentationResult {
  bool? ignore;
  PNoAudienceMatchPresentationResult(this.ignore);
}

class PPaywallPresentationResult extends PPresentationResult {
  PExperiment experiment;
  PPaywallPresentationResult(this.experiment);
}

class PHoldoutPresentationResult extends PPresentationResult {
  PExperiment experiment;
  PHoldoutPresentationResult(this.experiment);
}

class PPaywallNotAvailablePresentationResult extends PPresentationResult {
  bool? ignore;
  PPaywallNotAvailablePresentationResult(this.ignore);
}
// ============= HOST APIs =============

@HostApi()
abstract class PSuperwallHostApi {
  @async
  void configure(
    String apiKey, {
    PPurchaseControllerHost? purchaseController,
    PSuperwallOptions? options,
    PConfigureCompletionHost? completion,
  });

  void reset();
  void setDelegate(bool hasDelegate);

  @async
  List<PConfirmedAssignment> confirmAllAssignments();

  // The assignments made so far, without confirming the rest.
  List<PConfirmedAssignment> getAssignments();

  // Fetches the configuration again.
  void refreshConfiguration();

  PEventTrackingBehavior getEventTrackingBehavior();
  void setEventTrackingBehavior(PEventTrackingBehavior behavior);

  // `null` follows the system interface style.
  void setInterfaceStyle(PInterfaceStyle? interfaceStyle);

  @async
  PRestorationResult restorePurchases();

  // Logging methods
  String getLogLevel();
  void setLogLevel(String logLevel);

  // User attributes methods
  Map<String, Object> getUserAttributes();
  // A `null` value removes the attribute.
  void setUserAttributes(Map<String, Object?> userAttributes);

  // Integration attributes methods
  void setIntegrationAttribute(PIntegrationAttribute attribute, String? value);
  void setIntegrationAttributes(Map<PIntegrationAttribute, String?> attributes);
  Map<String, String> getIntegrationAttributes();

  @async
  Map<String, Object> getDeviceAttributes();

  @async
  String consume(String purchaseToken);

  // Products & purchasing outside of a paywall
  @async
  List<PStoreProduct> getProducts(List<String> productIds);

  @async
  PPurchaseResult purchase(String productId);

  // Android only: owned one-time products in the PURCHASED state.
  @async
  List<POwnedInAppPurchase> queryInAppPurchases();

  // Locale methods
  String? getLocaleIdentifier();
  void setLocaleIdentifier(String? localeIdentifier);

  // Ad consent (iOS only)
  PAdConsent getAdConsent();
  void setAdConsent(PAdConsent adConsent);

  // User identity methods
  String getUserId();
  bool getIsLoggedIn();
  bool getIsInitialized();
  void identify(String userId, PIdentityOptions? identityOptions);

  // Entitlements methods
  PEntitlements getEntitlements();
  List<PEntitlement> getEntitlementsByProductIds(List<String> productIds);

  // CustomerInfo methods
  @async
  PCustomerInfo getCustomerInfo();

  // Fetches the latest customer info from the store and Superwall instead
  // of returning the cached value. Needs iOS SDK 4.19.0, which is only
  // used when the plugin is built with Swift Package Manager; otherwise,
  // and on Android, this returns the same as getCustomerInfo.
  @async
  PCustomerInfo refreshCustomerInfo();

  // Subscription status methods
  PSubscriptionStatus getSubscriptionStatus();
  void setSubscriptionStatus(PSubscriptionStatus subscriptionStatus);

  // Configuration methods
  PConfigurationStatus getConfigurationStatus();
  bool getIsConfigured();

  // Presentation methods
  @async
  PPresentationResult getPresentationResult(
      String placement, Map<String, Object>? params);

  // Paywall methods
  bool getIsPaywallPresented();
  void preloadAllPaywalls();
  void preloadPaywallsForPlacements(List<String> placementNames);
  void unloadAllPaywalls();
  void unloadPaywallsForPlacements(List<String> placementNames);
  bool handleDeepLink(String url);
  void togglePaywallSpinner(bool isHidden);
  PPaywallInfo? getLatestPaywallInfo();
  @async
  void registerPlacement(String placement,
      {Map<String, Object>? params,
      PPaywallPresentationHandlerHost? handler,
      PFeatureHandlerHost? feature});
  // Presentation methods
  void dismiss();

  // Customer Center
  @async
  void presentCustomerCenter(PCustomerCenterConfiguration? configuration,
      PCustomerCenterDelegateHost? delegate);
  @async
  void dismissCustomerCenter();

  // Override products by name globally - getter and setter
  Map<String, String>? getOverrideProductsByName();
  void setOverrideProductsByName(Map<String, String>? overrideProducts);

  // Push notifications. On iOS, setPushToken takes the APNs device token as a
  // hex string, and handleNotificationOpen does nothing.
  void setPushToken(String token);
  void optOutOfNotifications();
  void optInToNotifications();
  void handleNotificationOpen(Map<String, String> data);

  // Cancels the local notifications Superwall scheduled, such as trial
  // reminders.
  void cancelAllScheduledNotifications();

  // Shows an alert over the presented paywall. Completes with `true` when
  // the action button was tapped and `false` when the alert was closed.
  // Android only.
  @async
  bool showAlert(String? title, String? message, String? actionTitle,
      String? closeActionTitle);

  // Opens the page where the user restores their web purchases.
  // Android only.
  void openRestoreOnWeb();

  // The ID purchases are attributed to in Google Play. Android only.
  String? getExternalAccountId();

  // Entitlements granted outside of the store, such as by your own
  // server. iOS only.
  List<PEntitlement> getGrantedEntitlements();
  void setGrantedEntitlements(List<PEntitlement> entitlements);
}

@FlutterApi()
abstract class PSuperwallDelegateGenerated {
  void subscriptionStatusDidChange(
      PSubscriptionStatus from, PSubscriptionStatus to);
  void handleSuperwallEvent(PSuperwallEventInfo eventInfo);
  void handleCustomPaywallAction(String name);
  void willDismissPaywall(PPaywallInfo paywallInfo);
  void willPresentPaywall(PPaywallInfo paywallInfo);
  void didDismissPaywall(PPaywallInfo paywallInfo);
  void didPresentPaywall(PPaywallInfo paywallInfo);
  void paywallWillOpenURL(String url);
  void paywallWillOpenDeepLink(String url);
  void handleLog(String level, String scope, String? message,
      Map<String, Object>? info, String? error);
  void willRedeemLink();
  void didRedeemLink(PRedemptionResult result);
  void handleSuperwallDeepLink(String fullURL, List<String> pathComponents,
      Map<String, String> queryParameters);
  void customerInfoDidChange(PCustomerInfo from, PCustomerInfo to);
  void userAttributesDidChange(Map<String, Object> newAttributes);
}

/// How the store should charge when a purchase replaces an existing
/// subscription. Android only.
enum PProductReplacementMode { storeDefault, chargeProrated, chargeFullPrice }

/// The existing subscription a purchase replaces. Android only.
class PProductReplacement {
  PProductReplacementMode mode;
  String? oldProductId;
  String? oldPurchaseToken;
  PProductReplacement(this.mode, this.oldProductId, this.oldPurchaseToken);
}

// ============= FLUTTER APIs =============

@FlutterApi()
abstract class PPurchaseControllerGenerated {
  @async
  PPurchaseResult purchaseFromAppStore(String productId);

  @async
  PPurchaseResult purchaseFromGooglePlay(String productId, String? basePlanId,
      String? offerId, PProductReplacement? replacement);

  @async
  PRestorationResult restorePurchases();
}

@FlutterApi()
abstract class PConfigureCompletionGenerated {
  void onConfigureCompleted(bool success);
}

@FlutterApi()
abstract class PPaywallPresentationHandlerGenerated {
  void onPresent(PPaywallInfo paywallInfo);

  /// Called when the paywall is about to be dismissed.
  void onWillDismiss(PPaywallInfo paywallInfo, PPaywallResult paywallResult);
  void onDismiss(PPaywallInfo paywallInfo, PPaywallResult paywallResult);
  void onError(String error);
  /// [experiment] is set when [reason] is `holdout`.
  void onSkip(PPaywallSkippedReason reason, PExperiment? experiment);

  /// Called when the paywall requests a custom callback.
  /// Returns a result indicating success/failure with optional data.
  @async
  PCustomCallbackResult onCustomCallback(PCustomCallback callback);
}

/// The loading state of an embedded paywall.
enum PPaywallLoadingState {
  unknown,
  loadingPurchase,
  loadingUrl,
  manualLoading,
  ready,
}

/// The callbacks of one embedded `PaywallView`.
///
/// The view is a platform view with the type
/// `superwallkit_flutter/paywall_view`. Its creation params are a map with
/// `hostId` (String), `placement` (String) and `params` (Map, optional).
/// The message channel suffix of this API is that `hostId`.
@FlutterApi()
abstract class PPaywallViewCallbackGenerated {
  /// The paywall for the placement started loading.
  void onLoadStart();

  /// The paywall was retrieved and added to the view.
  void onPresent(PPaywallInfo paywallInfo);

  /// The paywall finished with [result]. When [shouldDismiss] is `true` the
  /// paywall has been removed from the view and the app should remove the
  /// view itself.
  void onFinished(
      PPaywallInfo paywallInfo, PPaywallResult result, bool shouldDismiss);

  /// No paywall is shown. [experiment] is set when [reason] is `holdout`.
  void onSkip(PPaywallSkippedReason reason, PExperiment? experiment);

  /// The paywall couldn't be retrieved.
  void onError(String error);

  /// The paywall's loading state changed. iOS only.
  void onLoadingStateChanged(PPaywallLoadingState state);

  /// Called when the paywall requests a custom callback. iOS only.
  @async
  PCustomCallbackResult onCustomCallback(PCustomCallback callback);
}

@FlutterApi()
abstract class PCustomerCenterDelegateGenerated {
  @async
  bool shouldRestorePurchases();
  void didSelectAction(PCustomerCenterAction action, String pathId,
      PCustomerCenterPurchase? purchase);
  void didCompleteSurvey(String surveyId, String optionId,
      PCustomerCenterAction action, String pathId);
  void didCompleteRefundRequest(
      String productId, PCustomerCenterRefundStatus status);
  void didDismiss();

  // The `onDismiss` passed to `presentCustomerCenter`. Also called when the
  // Customer Center couldn't be presented.
  void onDismiss();
}

@FlutterApi()
abstract class PFeatureHandlerGenerated {
  void onFeature(String id);
}

@FlutterApi()
abstract class POnBackPressedGenerated {
  void onBackPressed(PPaywallInfo? paywallInfo);
}

@EventChannelApi()
abstract class SuperwallEventStreams {
  PSubscriptionStatus streamSubscriptionStatus();
  PCustomerInfo streamCustomerInfo();
}
