import Flutter
import SuperwallKit
import UIKit
import Foundation
import Combine
import UserNotifications

final class SuperwallHost : NSObject, PSuperwallHostApi {
  private let flutterBinaryMessenger: FlutterBinaryMessenger
  private var streamHandler: SubscriptionStatusStreamHandlerImpl?
  private var customerInfoStreamHandler: CustomerInfoStreamHandlerImpl?
  private var presentationHandlers: [String: PaywallPresentationHandlerHost] = [:]

  init(flutterBinaryMessenger: FlutterBinaryMessenger) {
    self.flutterBinaryMessenger = flutterBinaryMessenger
    super.init()
    PSuperwallHostApiSetup.setUp(binaryMessenger: flutterBinaryMessenger, api: self)
    self.streamHandler = SubscriptionStatusStreamHandlerImpl()
    self.customerInfoStreamHandler = CustomerInfoStreamHandlerImpl()
  }

  func configure(apiKey: String, purchaseController: PPurchaseControllerHost?, options: PSuperwallOptions?, completion: PConfigureCompletionHost?, completion completion_: @escaping (Result<Void, Error>) -> Void) {
    let sdkOptions = options?.toSdkOptions() ?? SuperwallOptions()
    let controller: PurchaseController? = purchaseController != nil ?
    PurchaseControllerHost(flutterController: { PPurchaseControllerGenerated(binaryMessenger: self.flutterBinaryMessenger) }) : nil

    var configCompletion: (() -> Void)? = nil
    if completion != nil {
      configCompletion = { [weak self] in
        guard let self = self else { return }
        PConfigureCompletionGenerated(binaryMessenger: self.flutterBinaryMessenger)
          .onConfigureCompleted(success: true, completion: { _ in })
      }
    }

    if let streamHandler = self.streamHandler {
      StreamSubscriptionStatusStreamHandler.register(with: flutterBinaryMessenger, streamHandler: streamHandler)
    }

    if let customerInfoStreamHandler = self.customerInfoStreamHandler {
      StreamCustomerInfoStreamHandler.register(with: flutterBinaryMessenger, streamHandler: customerInfoStreamHandler)
    }

    Superwall.configure(
      apiKey: apiKey,
      purchaseController: controller,
      options: sdkOptions,
      completion: configCompletion
    )

    completion_(.success(()))
  }

  func reset() {
    Superwall.shared.reset()
  }

  func getDeviceAttributes(completion: @escaping (Result<[String : Any], any Error>) -> Void) {
    Task {
      let deviceAttributes = await Superwall.shared.getDeviceAttributes()
      completion(.success(deviceAttributes))
    }
  }

  func setDelegate(hasDelegate: Bool) {
    if hasDelegate {
      let delegate = PSuperwallDelegateGenerated(binaryMessenger: self.flutterBinaryMessenger)
      let flutterDelegate = { [weak self] () -> PSuperwallDelegateGenerated in
        guard self != nil else {
          fatalError("Binary messenger is nil")
        }
        return delegate
      }
      Superwall.shared.delegate = SuperwallDelegateHost(flutterDelegate: flutterDelegate)
    } else {
      Superwall.shared.delegate = nil
    }
  }

  func confirmAllAssignments(completion: @escaping (Result<[PConfirmedAssignment], Error>) -> Void) {
    Task {
      let result = await Superwall.shared.confirmAllAssignments()
      let mappedResult = result.map { $0.pigeonify() }
      completion(.success(mappedResult))
    }
  }

  func getAssignments() -> [PConfirmedAssignment] {
    return Superwall.shared.getAssignments().map { $0.pigeonify() }
  }

  func refreshConfiguration() {
    Superwall.shared.refreshConfiguration(completion: nil)
  }

  func getEventTrackingBehavior() -> PEventTrackingBehavior {
    return Superwall.shared.eventTrackingBehavior.pigeonify()
  }

  func setEventTrackingBehavior(behavior: PEventTrackingBehavior) {
    Superwall.shared.eventTrackingBehavior = behavior.toSdk()
  }

  func setInterfaceStyle(interfaceStyle: PInterfaceStyle?) {
    let style: InterfaceStyle?
    switch interfaceStyle {
    case .light:
      style = .light
    case .dark:
      style = .dark
    case nil:
      // Follows the system interface style.
      style = nil
    }
    Superwall.shared.setInterfaceStyle(to: style)
  }

  func getLogLevel() -> String {
    let logLevel = Superwall.shared.logLevel
    switch logLevel {
    case .debug: return "debug"
    case .info: return "info"
    case .warn: return "warn"
    case .error: return "error"
    case .none: return "none"
    @unknown default: return "none"
    }
  }

  func setLogLevel(logLevel: String) {
    switch logLevel {
    case "debug":
      Superwall.shared.logLevel = .debug
    case "info":
      Superwall.shared.logLevel = .info
    case "warn":
      Superwall.shared.logLevel = .warn
    case "error":
      Superwall.shared.logLevel = .error
    case "none":
      Superwall.shared.logLevel = .none
    default:
      break
    }
  }

  func getUserAttributes() -> [String : Any] {
    return Superwall.shared.userAttributes
  }

  func setUserAttributes(userAttributes: [String : Any?]) {
    // Pigeon passes a Dart `null` as `NSNull`, which the SDK would store as a
    // value. Only `nil` removes the attribute.
    let attributes = userAttributes.mapValues { value -> Any? in
      value is NSNull ? nil : value
    }
    Superwall.shared.setUserAttributes(attributes)
  }

  func setIntegrationAttribute(attribute: PIntegrationAttribute, value: String?) {
    // Attributes the iOS SDK doesn't support are ignored.
    guard let swAttribute = attribute.toSwiftIntegrationAttribute() else { return }
    Superwall.shared.setIntegrationAttribute(swAttribute, value)
  }

  func setIntegrationAttributes(attributes: [PIntegrationAttribute : String?]) {
    let swAttributes = attributes.reduce(into: [IntegrationAttribute: String?]()) { result, pair in
      guard let swAttribute = pair.key.toSwiftIntegrationAttribute() else { return }
      result[swAttribute] = pair.value
    }
    Superwall.shared.setIntegrationAttributes(swAttributes)
  }

  func getIntegrationAttributes() -> [String : String] {
    return Superwall.shared.integrationAttributes
  }

  func getLocaleIdentifier() -> String? {
    return Superwall.shared.localeIdentifier
  }

  func setLocaleIdentifier(localeIdentifier: String?) {
    Superwall.shared.localeIdentifier = localeIdentifier
  }

  func getUserId() -> String {
    return Superwall.shared.userId
  }

  func getIsLoggedIn() -> Bool {
    return Superwall.shared.isLoggedIn
  }

  func getIsInitialized() -> Bool {
    return Superwall.isInitialized
  }

  func identify(userId: String, identityOptions: PIdentityOptions?, completion: @escaping (Result<Void, Error>) -> Void) {
    let options = identityOptions != nil ?
    IdentityOptions(
      restorePaywallAssignments: identityOptions?.restorePaywallAssignments ?? false
    ) : nil

    Superwall.shared.identify(userId: userId, options: options)
    completion(.success(()))
  }

  func identify(userId: String, identityOptions: PIdentityOptions?) throws {
    let options = identityOptions != nil ?
    IdentityOptions(
      restorePaywallAssignments: identityOptions?.restorePaywallAssignments ?? false
    ) : nil

    Superwall.shared.identify(userId: userId, options: options)
  }

  func getEntitlements() -> PEntitlements {
    let swEntitlements = Superwall.shared.entitlements
    return PEntitlements(
      active: swEntitlements.active.map { $0.pigeonify() },
      inactive: swEntitlements.inactive.map { $0.pigeonify() },
      all: swEntitlements.all.map { $0.pigeonify() },
      web: swEntitlements.web.map { $0.pigeonify() }
    )
  }

  func getEntitlementsByProductIds(productIds: [String]) -> [PEntitlement] {
    let productIdSet = Set(productIds)
    let result = Superwall.shared.entitlements.byProductIds(productIdSet)
    return result.map { $0.pigeonify() }
  }

  func getCustomerInfo(completion: @escaping (Result<PCustomerInfo, Error>) -> Void) {
    Task {
      let customerInfo = await Superwall.shared.getCustomerInfo()
      completion(.success(customerInfo.pigeonify()))
    }
  }

  func refreshCustomerInfo(completion: @escaping (Result<PCustomerInfo, Error>) -> Void) {
    Task {
      #if SWIFT_PACKAGE
      let customerInfo = await Superwall.shared.refreshCustomerInfo()
      #else
      // CocoaPods builds use SuperwallKit 4.18.3, which can't force a refresh,
      // so this returns the cached customer info.
      let customerInfo = await Superwall.shared.getCustomerInfo()
      #endif
      completion(.success(customerInfo.pigeonify()))
    }
  }

  func getGrantedEntitlements() -> [PEntitlement] {
    return Superwall.shared.grantedEntitlements.map { $0.pigeonify() }
  }

  func setGrantedEntitlements(entitlements: [PEntitlement]) {
    Superwall.shared.grantedEntitlements = Set<Entitlement>(entitlements.map {
      return Entitlement(id: $0.id)
    })
  }

  func getSubscriptionStatus() -> PSubscriptionStatus {
    let swStatus = Superwall.shared.subscriptionStatus

    switch swStatus {
    case .active(let entitlements):
      return PActive(entitlements: entitlements.map { $0.pigeonify() })
    case .inactive:
      return PInactive(ignore: false)
    case .unknown:
      return PUnknown(ignore: false)
    }
  }

  func setSubscriptionStatus(subscriptionStatus: PSubscriptionStatus) {
    let swStatus: SubscriptionStatus

    switch subscriptionStatus {
    case let active as PActive:
      let entitlements = Set<Entitlement>(active.entitlements.map {
        return Entitlement(id: $0.id)
      })
      swStatus = .active(entitlements)
    case is PInactive:
      swStatus = .inactive
    case is PUnknown:
      swStatus = .unknown
    default:
      swStatus = .unknown
    }

    Superwall.shared.subscriptionStatus = swStatus
  }

  func getConfigurationStatus() -> PConfigurationStatus {
    switch Superwall.shared.configurationStatus {
    case .configured:
      return .configured
    case .failed:
      return .failed
    case .pending:
      return .pending
    @unknown default:
      return .pending
    }
  }

  func getIsConfigured() -> Bool {
    return Superwall.shared.configurationStatus == .configured
  }

  func getIsPaywallPresented() -> Bool {
    return Superwall.shared.isPaywallPresented
  }

  func preloadAllPaywalls() {
    Superwall.shared.preloadAllPaywalls()
  }

  func preloadPaywallsForPlacements(placementNames: [String]) {
    let placementSet = Set<String>(placementNames)
    Superwall.shared.preloadPaywalls(forPlacements: placementSet)
  }

  // Added in SuperwallKit 4.20.0, which is only available through Swift Package
  // Manager. CocoaPods builds are pinned to 4.18.3, so these do nothing there.
  func unloadAllPaywalls() {
    #if SWIFT_PACKAGE
    Superwall.shared.unloadAllPaywalls()
    #endif
  }

  func unloadPaywallsForPlacements(placementNames: [String]) {
    #if SWIFT_PACKAGE
    Superwall.shared.unloadPaywalls(forPlacements: Set(placementNames))
    #endif
  }

  func handleDeepLink(url: String) -> Bool {
    guard let url = URL(string: url) else { return false }
    return Superwall.handleDeepLink(url)
  }

  func togglePaywallSpinner(isHidden: Bool) {
    Superwall.shared.togglePaywallSpinner(isHidden: isHidden)
  }

  func getLatestPaywallInfo() -> PPaywallInfo? {
    return Superwall.shared.latestPaywallInfo.map { $0.pigeonify() }
  }

  func registerPlacement(
    placement: String,
    params: [String : Any]?,
    handler: PPaywallPresentationHandlerHost?,
    feature: PFeatureHandlerHost?,
    completion: @escaping (Result<Void, Error>) -> Void
  ) {
    let presentationHandler: PaywallPresentationHandler?

    if handler != nil {
      let flutterHandler = PPaywallPresentationHandlerGenerated(
        binaryMessenger: self.flutterBinaryMessenger,
        messageChannelSuffix: placement
      )
      let handlerHost = PaywallPresentationHandlerHost(
        flutterHandler: flutterHandler,
        placement: placement,
        cleanupCallback: { [weak self] placement in
          self?.presentationHandlers.removeValue(forKey: placement)
        }
      )
      presentationHandlers[placement] = handlerHost
      presentationHandler = handlerHost.handler
    } else {
      presentationHandler = nil
    }

    let featureHandler = feature != nil ? { [self] in
      let flutterHandler = PFeatureHandlerGenerated(
        binaryMessenger: self.flutterBinaryMessenger,
        messageChannelSuffix: placement
      )
      flutterHandler.onFeature(id: placement, completion: { _ in })
    } : nil

    if let featureHandler = featureHandler {
      Superwall.shared.register(
        placement: placement,
        params: params,
        handler: presentationHandler,
        feature: featureHandler
      )
    } else {
      Superwall.shared.register(
        placement: placement,
        params: params,
        handler: presentationHandler
      )
    }

    completion(.success(()))
  }

  func dismiss() {
    Task {
      await Superwall.shared.dismiss()
    }
  }

  func getOverrideProductsByName() -> [String : String]? {
    return Superwall.shared.overrideProductsByName
  }

  func setOverrideProductsByName(overrideProducts: [String : String]?) {
    Superwall.shared.overrideProductsByName = overrideProducts
  }

  func restorePurchases(completion: @escaping (Result<any PRestorationResult, any Error>) -> Void) {
    Superwall.shared.restorePurchases { result in
      switch result {
      case .restored:
        completion(.success(PRestorationRestored()))
      case .failed(let error):
        completion(.success(PRestorationFailed(error: error?.localizedDescription)))
      }
    }
  }

  func getPresentationResult(
    placement: String,
    params: [String : Any]?,
    completion: @escaping (Result<any PPresentationResult, any Error>) -> Void
  ) {
    Superwall.shared.getPresentationResult(
      forPlacement: placement,
      params: params
    ) { result in
      completion(.success(result.pigeonify()))
    }
  }

  func consume(purchaseToken: String, completion: @escaping (Result<String, Error>) -> Void) {
    Task {
      completion(.success(purchaseToken))
    }
  }

  func getProducts(productIds: [String], completion: @escaping (Result<[PStoreProduct], Error>) -> Void) {
    Task {
      let products = await Superwall.shared.products(for: Set(productIds))
      let productsById = Dictionary(
        products.map { ($0.productIdentifier, $0) },
        uniquingKeysWith: { first, _ in first }
      )
      // Preserve the requested order and omit identifiers the store didn't return.
      var seen = Set<String>()
      let result = productIds
        .filter { seen.insert($0).inserted }
        .compactMap { productsById[$0]?.pigeonify() }
      completion(.success(result))
    }
  }

  func purchase(productId: String, completion: @escaping (Result<any PPurchaseResult, Error>) -> Void) {
    Task {
      let products = await Superwall.shared.products(for: [productId])
      guard let product = products.first(where: { $0.productIdentifier == productId }) else {
        completion(.success(PPurchaseFailed(error: "Product with id \(productId) not found")))
        return
      }
      let result = await Superwall.shared.purchase(product)
      switch result {
      case .purchased:
        completion(.success(PPurchasePurchased()))
      case .cancelled:
        completion(.success(PPurchaseCancelled()))
      case .pending:
        completion(.success(PPurchasePending()))
      case .failed(let error):
        completion(.success(PPurchaseFailed(error: error.localizedDescription)))
      }
    }
  }

  func queryInAppPurchases(completion: @escaping (Result<[POwnedInAppPurchase], Error>) -> Void) {
    completion(.failure(PigeonError(
      code: "unsupported",
      message: "queryInAppPurchases is only available on Android.",
      details: nil
    )))
  }

  func presentCustomerCenter(
    configuration: PCustomerCenterConfiguration?,
    delegate: PCustomerCenterDelegateHost?,
    completion: @escaping (Result<Void, Error>) -> Void
  ) {
    let flutterDelegate = delegate.map {
      PCustomerCenterDelegateGenerated(
        binaryMessenger: flutterBinaryMessenger,
        messageChannelSuffix: $0.hostId ?? ""
      )
    }
    Task { @MainActor in
      let host = flutterDelegate.map { CustomerCenterDelegateHost(flutterDelegate: $0) }
      var onDismiss: (() -> Void)? = nil
      if let host = host {
        onDismiss = { host.onDismiss() }
      }

      let previouslyPresented = Self.presentedCustomerCenter()
      Superwall.shared.presentCustomerCenter(
        configuration: configuration?.toSdk(),
        delegate: host,
        onDismiss: onDismiss
      )

      // The SDK only logs when it can't present (not configured, one already presented, or
      // nowhere to present from), and then never calls `onDismiss`. Call it here so Flutter
      // releases the delegate and hears about it, as on Android.
      let presented = Self.presentedCustomerCenter()
      if presented == nil || presented === previouslyPresented {
        onDismiss?()
      }
      completion(.success(()))
    }
  }

  func dismissCustomerCenter(completion: @escaping (Result<Void, Error>) -> Void) {
    Task { @MainActor in
      // The SDK returns without calling the completion when it isn't configured.
      guard Superwall.isInitialized else {
        completion(.success(()))
        return
      }
      Superwall.shared.dismissCustomerCenter {
        completion(.success(()))
      }
    }
  }

  /// The Customer Center currently presented in any window, if there is one.
  @MainActor
  private static func presentedCustomerCenter() -> CustomerCenterViewController? {
    let windows = UIApplication.shared.connectedScenes
      .compactMap { $0 as? UIWindowScene }
      .flatMap { $0.windows }
    for window in windows {
      var controller = window.rootViewController
      while let current = controller {
        if let customerCenter = current as? CustomerCenterViewController {
          return customerCenter
        }
        controller = current.presentedViewController
      }
    }
    return nil
  }

  func getAdConsent() -> PAdConsent {
    return Superwall.shared.adConsent.pigeonify()
  }

  func setAdConsent(adConsent: PAdConsent) {
    Superwall.shared.adConsent = adConsent.toSdk()
  }

  // Push tokens and notification opt-outs were added in SuperwallKit 4.20.1,
  // which is only available through Swift Package Manager. CocoaPods builds
  // are pinned to 4.18.3, so these do nothing there.
  func setPushToken(token: String) {
    #if SWIFT_PACKAGE
    // On iOS the token is the APNs device token as a hex string.
    guard let deviceToken = Self.data(fromHexString: token) else {
      print("[Superwall] setPushToken ignored a token that isn't a hex-encoded APNs device token.")
      return
    }
    Superwall.setPushToken(deviceToken)
    #endif
  }

  func optOutOfNotifications() {
    #if SWIFT_PACKAGE
    Superwall.optOutOfNotifications()
    #endif
  }

  func optInToNotifications() {
    #if SWIFT_PACKAGE
    Superwall.optInToNotifications()
    #endif
  }

  // The iOS SDK only counts opens from a `UNNotificationResponse`, which can't
  // be rebuilt from a data payload, so this does nothing on iOS.
  func handleNotificationOpen(data: [String : String]) {}

  /// Decodes a hex string, such as an APNs device token, into bytes. Spaces
  /// and angle brackets are ignored. Returns `nil` for an empty string or one
  /// that isn't valid hex.
  static func data(fromHexString hexString: String) -> Data? {
    let hex = hexString.filter { !" <>".contains($0) }
    guard !hex.isEmpty, hex.count % 2 == 0, hex.allSatisfy(\.isHexDigit) else { return nil }
    var bytes = [UInt8]()
    bytes.reserveCapacity(hex.count / 2)
    var index = hex.startIndex
    while index < hex.endIndex {
      let next = hex.index(index, offsetBy: 2)
      guard let byte = UInt8(hex[index..<next], radix: 16) else { return nil }
      bytes.append(byte)
      index = next
    }
    return Data(bytes)
  }

  // The iOS SDK has no public alert API, so no alert is shown.
  func showAlert(
    title: String?,
    message: String?,
    actionTitle: String?,
    closeActionTitle: String?,
    completion: @escaping (Result<Bool, Error>) -> Void
  ) {
    completion(.success(false))
  }

  // Android only.
  func openRestoreOnWeb() {}

  // The external account ID is a Google Play concept, so there's none on iOS.
  func getExternalAccountId() -> String? {
    return nil
  }

  func cancelAllScheduledNotifications() {
    UNUserNotificationCenter.current().removeAllPendingSuperwallNotificationRequests()
  }
}

final class SubscriptionStatusStreamHandlerImpl: StreamSubscriptionStatusStreamHandler {
  private var eventSink: PigeonEventSink<PSubscriptionStatus>?
  private var cancellable: AnyCancellable?

  override func onListen(withArguments arguments: Any?, sink: PigeonEventSink<PSubscriptionStatus>) {
    eventSink = sink
    cancellable = Superwall.shared.$subscriptionStatus
      .sink { [weak self] status in
        guard let self = self else { return }
        switch status {
        case .active(let entitlements):
          self.eventSink?.success(PActive(entitlements: entitlements.map { $0.pigeonify() }))
        case .inactive:
          self.eventSink?.success(PInactive(ignore: false))
        case .unknown:
          self.eventSink?.success(PUnknown(ignore: false))
        }
      }
  }

  override func onCancel(withArguments arguments: Any?) {
    cancellable?.cancel()
    cancellable = nil
    eventSink = nil
  }
}

final class CustomerInfoStreamHandlerImpl: StreamCustomerInfoStreamHandler {
  private var eventSink: PigeonEventSink<PCustomerInfo>?
  private var streamTask: Task<Void, Never>?
  private var cancellable: AnyCancellable?

  override func onListen(withArguments arguments: Any?, sink: PigeonEventSink<PCustomerInfo>) {
    eventSink = sink

    // Use the SDK's customerInfoStream which already has proper deduplication
    if #available(iOS 15.0, *) {
      streamTask = Task { @MainActor [weak self] in
        for await customerInfo in Superwall.shared.customerInfoStream {
          guard let self = self else { return }
          self.eventSink?.success(customerInfo.pigeonify())
        }
      }
    } else {
      // Fallback for iOS 14 - use Combine with removeDuplicates
      // CustomerInfo conforms to Equatable, so this will properly deduplicate
      cancellable = Superwall.shared.$customerInfo
        .removeDuplicates()
        .sink { [weak self] customerInfo in
          guard let self = self else { return }
          self.eventSink?.success(customerInfo.pigeonify())
        }
    }
  }

  override func onCancel(withArguments arguments: Any?) {
    streamTask?.cancel()
    streamTask = nil
    cancellable?.cancel()
    cancellable = nil
    eventSink = nil
  }
}

// MARK: - PIntegrationAttribute Extension
extension PIntegrationAttribute {
  /// Returns `nil` for attributes the iOS SDK doesn't support.
  func toSwiftIntegrationAttribute() -> IntegrationAttribute? {
    switch self {
    case .adjustId:
      return .adjustId
    case .amplitudeDeviceId:
      return .amplitudeDeviceId
    case .amplitudeUserId:
      return .amplitudeUserId
    case .appsflyerId:
      return .appsflyerId
    case .brazeAliasName:
      return .brazeAliasName
    case .brazeAliasLabel:
      return .brazeAliasLabel
    case .onesignalId:
      return .onesignalId
    case .fbAnonId:
      return .fbAnonId
    case .firebaseAppInstanceId:
      return .firebaseAppInstanceId
    case .iterableUserId:
      return .iterableUserId
    case .iterableCampaignId:
      return .iterableCampaignId
    case .iterableTemplateId:
      return .iterableTemplateId
    case .mixpanelDistinctId:
      return .mixpanelDistinctId
    case .mparticleId:
      return .mparticleId
    case .clevertapId:
      return .clevertapId
    case .airshipChannelId:
      return .airshipChannelId
    case .kochavaDeviceId:
      return .kochavaDeviceId
    case .tenjinId:
      return .tenjinId
    case .posthogUserId:
      return .posthogUserId
    case .customerioId:
      return .customerioId
    case .appstackId:
      return .appstackId
    case .airbridgeId:
      return .airbridgeId
    case .firebaseInstallationId:
      return .firebaseInstallationId
    case .singularDeviceId:
      return .singularDeviceId
    case .meta, .amplitude, .mixpanel, .googleAds, .googleAppSetId, .custom:
      // Android only.
      return nil
    }
  }
}

// MARK: - Assignment Extension
extension Assignment {
  func pigeonify() -> PConfirmedAssignment {
    return PConfirmedAssignment(
      experimentId: experimentId,
      variant: PVariant(
        id: variant.id,
        type: variant.type == .treatment ? .treatment : .holdout,
        paywallId: variant.paywallId
      )
    )
  }
}

// MARK: - EventTrackingBehavior Extensions
extension EventTrackingBehavior {
  func pigeonify() -> PEventTrackingBehavior {
    switch self {
    case .all:
      return .all
    case .superwallOnly:
      return .superwallOnly
    case .none:
      return .none
    @unknown default:
      return .all
    }
  }
}

extension PEventTrackingBehavior {
  func toSdk() -> EventTrackingBehavior {
    switch self {
    case .all:
      return .all
    case .superwallOnly:
      return .superwallOnly
    case .none:
      return .none
    }
  }
}
