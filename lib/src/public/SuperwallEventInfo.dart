import 'package:superwallkit_flutter/src/public/StoreTransaction.dart';
import 'package:superwallkit_flutter/superwallkit_flutter.dart';
import 'package:superwallkit_flutter/src/generated/superwallhost.g.dart';

/// Contains information about the internally tracked superwall placement.
class SuperwallEventInfo {
  SuperwallEvent event;
  Map<dynamic, dynamic>? params;

  SuperwallEventInfo({required this.event, this.params});

  factory SuperwallEventInfo.fromPEventInfo(PSuperwallEventInfo eventInfo) {
    return SuperwallEventInfo(
      event: SuperwallEvent.fromPEventType(eventInfo),
      params: eventInfo.params,
    );
  }
}

@Deprecated('Use EventType instead')
typedef PlacementType = EventType;

@Deprecated('Use SuperwallEvent instead')
typedef SuperwallPlacement = SuperwallEvent;

@Deprecated('Use SuperwallEventInfo instead')
typedef SuperwallPlacementInfo = SuperwallEventInfo;

enum EventType {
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
  paywallResourceLoadFail,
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

  /// The Customer Center was presented. `params` include `screen`
  /// (`management` or `no_purchases`) and, on iOS, `presentation`.
  customerCenterOpen,

  /// The Customer Center was dismissed.
  customerCenterClose,

  /// The user tapped a path in the Customer Center. `params` include
  /// `action`, `path_id` and, when relevant, `product_id`, `url` and
  /// `custom_identifier`.
  customerCenterAction,

  /// The user answered a Customer Center survey. `params` include
  /// `survey_id`, `option_id`, `action`, `path_id` and, when relevant,
  /// `product_id`.
  customerCenterSurveyResponse,

  /// A refund request started from the Customer Center completed. `params`
  /// include `product_id` and `status`.
  customerCenterRefundRequest,

  /// A paywall teleported the user to a web flow in the browser, such as its
  /// checkout page. Carries the paywall's [SuperwallEvent.paywallInfo].
  teleportOpen,

  /// iOS only. A return link (`yourscheme://superwall/return` or
  /// `https://<subdomain>.superwall.link/app-link/superwall/return`) brought
  /// the user back to the app from a teleported web flow. Tracked instead of
  /// [deepLink], and doesn't dismiss the presented paywall. Carries the
  /// presented paywall's [SuperwallEvent.paywallInfo], if there is one, and
  /// `params` may include `reason`.
  teleportReturn,

  /// Android only. Install attribution was matched to an ad click, or failed
  /// to match. `params` include `provider` (`mmp`) and `matched`, and may
  /// include `source`, `confidence` (`high`, `medium` or `low`),
  /// `match_score` and `reason`.
  attributionMatch,

  /// Android only. The user was shown the review prompt after a paywall asked
  /// for a review.
  reviewGranted,

  /// Android only. The review prompt couldn't be shown after a paywall asked
  /// for a review.
  reviewDenied,

  /// The user started a Stripe checkout from a paywall. Carries the
  /// paywall's [SuperwallEvent.paywallInfo].
  stripeCheckoutStart,

  /// The user submitted a Stripe checkout. Carries the paywall's
  /// [SuperwallEvent.paywallInfo].
  stripeCheckoutSubmit,

  /// A Stripe checkout completed. Carries the paywall's
  /// [SuperwallEvent.paywallInfo].
  stripeCheckoutComplete,

  /// A Stripe checkout failed. Carries the paywall's
  /// [SuperwallEvent.paywallInfo].
  stripeCheckoutFail,

  /// The test mode modal was shown.
  testModeModalOpen,

  /// The test mode modal was closed.
  testModeModalClose,

  /// The user viewed a page of a multi-page paywall. Carries the paywall's
  /// [SuperwallEvent.paywallInfo] and the page's [SuperwallEvent.pageViewData].
  paywallPageView,

  /// The user's variant for each experiment in the configuration was chosen:
  /// each time the configuration loads, when the user resets, and when the
  /// variants saved for an identified user replace the ones chosen on the
  /// device.
  ///
  /// [SuperwallEvent.params] holds `assignments`, a JSON string listing each
  /// assignment's `experiment_id`, `variant_id`, `variant_type` and
  /// `is_sent_to_server`, `assignment_count`, and, when known,
  /// `app_transaction_id`, `app_install_date` and `first_seen_date`.
  ///
  /// iOS only, when the plugin is built with Swift Package Manager.
  experimentAssignments
}

class SuperwallEvent {
  final EventType type;

  // Optional per placement type
  final String? placementName;
  final Map<dynamic, dynamic>? deviceAttributes;
  final String? deepLinkUrl;
  final TriggerResult? result;
  final PaywallInfo? paywallInfo;
  final StoreTransaction? transaction;
  final StoreProduct? product;
  final String? error;
  final String? triggeredPlacementName;
  final Map<dynamic, dynamic>? params;
  final String? attempt;
  final String? name;
  final Survey? survey;
  final SurveyOption? selectedOption;
  final String? customResponse;
  final PaywallPresentationRequestStatus? status;
  final PaywallPresentationRequestStatusReason? reason;
  final RestoreType? restoreType;
  final Map<dynamic, dynamic>? userAttributes;
  final String? token;

  /// Describes the page that was viewed, for [EventType.paywallPageView].
  final PageViewData? pageViewData;

  /// The name of the permission, for [EventType.permissionRequested],
  /// [EventType.permissionGranted] and [EventType.permissionDenied].
  final String? permissionName;

  /// The identifier of the paywall that asked for the permission, for
  /// [EventType.permissionRequested], [EventType.permissionGranted] and
  /// [EventType.permissionDenied].
  final String? paywallIdentifier;

  /// The number of paywalls being preloaded, for
  /// [EventType.paywallPreloadStart] and [EventType.paywallPreloadComplete].
  final int? paywallCount;

  /// The kind of transaction that completed, for
  /// [EventType.transactionComplete]. iOS only.
  final TransactionType? transactionType;

  /// The result of the install attribution match, for
  /// [EventType.attributionMatch].
  final AttributionMatchInfo? attributionMatchInfo;

  /// The Customer Center action, for [EventType.customerCenterAction] and
  /// [EventType.customerCenterSurveyResponse].
  final CustomerCenterAction? customerCenterAction;

  /// The ID of the Customer Center path the user selected.
  final String? customerCenterPathId;

  /// The ID of the product a Customer Center event is about.
  final String? customerCenterProductId;

  /// The ID of the Customer Center survey that was answered, for
  /// [EventType.customerCenterSurveyResponse].
  final String? customerCenterSurveyId;

  /// The ID of the option selected in a Customer Center survey, for
  /// [EventType.customerCenterSurveyResponse].
  final String? customerCenterSurveyOptionId;

  /// The outcome of a refund request made from the Customer Center, for
  /// [EventType.customerCenterRefundRequest].
  final CustomerCenterRefundStatus? customerCenterRefundStatus;

  /// The Customer Center screen that opened, for
  /// [EventType.customerCenterOpen].
  final CustomerCenterScreenType? customerCenterScreen;

  /// How the Customer Center was presented, for
  /// [EventType.customerCenterOpen]. iOS only.
  final CustomerCenterPresentationStyle? customerCenterPresentationStyle;

  /// The customer info before the change, for
  /// [EventType.customerInfoDidChange]. Android only.
  final CustomerInfo? fromCustomerInfo;

  /// The customer info after the change, for
  /// [EventType.customerInfoDidChange]. Android only.
  final CustomerInfo? toCustomerInfo;

  /// The URL of the resource that failed to load, when a paywall resource
  /// fails to load. Android only.
  final String? resourceUrl;

  /// How long the shimmer view was shown, for
  /// [EventType.shimmerViewComplete]. Android only.
  final Duration? shimmerDuration;

  SuperwallEvent._(
      {required this.type,
      this.placementName,
      this.deviceAttributes,
      this.params,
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

  factory SuperwallEvent.fromPEventType(PSuperwallEventInfo eventInfo) {
    EventType type;

    // Map the PEventType to EventType
    switch (eventInfo.eventType) {
      case PEventType.firstSeen:
        type = EventType.firstSeen;
        break;
      case PEventType.appOpen:
        type = EventType.appOpen;
        break;
      case PEventType.appLaunch:
        type = EventType.appLaunch;
        break;
      case PEventType.identityAlias:
        type = EventType.identityAlias;
        break;
      case PEventType.appInstall:
        type = EventType.appInstall;
        break;
      case PEventType.restoreStart:
        type = EventType.restoreStart;
        break;
      case PEventType.restoreComplete:
        type = EventType.restoreComplete;
        break;
      case PEventType.restoreFail:
        type = EventType.restoreFail;
        break;
      case PEventType.sessionStart:
        type = EventType.sessionStart;
        break;
      case PEventType.deviceAttributes:
        type = EventType.deviceAttributes;
        break;
      case PEventType.subscriptionStatusDidChange:
        type = EventType.subscriptionStatusDidChange;
        break;
      case PEventType.appClose:
        type = EventType.appClose;
        break;
      case PEventType.deepLink:
        type = EventType.deepLink;
        break;
      case PEventType.triggerFire:
        type = EventType.triggerFire;
        break;
      case PEventType.paywallOpen:
        type = EventType.paywallOpen;
        break;
      case PEventType.paywallClose:
        type = EventType.paywallClose;
        break;
      case PEventType.paywallDecline:
        type = EventType.paywallDecline;
        break;
      case PEventType.transactionStart:
        type = EventType.transactionStart;
        break;
      case PEventType.transactionFail:
        type = EventType.transactionFail;
        break;
      case PEventType.transactionAbandon:
        type = EventType.transactionAbandon;
        break;
      case PEventType.transactionComplete:
        type = EventType.transactionComplete;
        break;
      case PEventType.subscriptionStart:
        type = EventType.subscriptionStart;
        break;
      case PEventType.freeTrialStart:
        type = EventType.freeTrialStart;
        break;
      case PEventType.transactionRestore:
        type = EventType.transactionRestore;
        break;
      case PEventType.transactionTimeout:
        type = EventType.transactionTimeout;
        break;
      case PEventType.userAttributes:
        type = EventType.userAttributes;
        break;
      case PEventType.nonRecurringProductPurchase:
        type = EventType.nonRecurringProductPurchase;
        break;
      case PEventType.paywallResponseLoadStart:
        type = EventType.paywallResponseLoadStart;
        break;
      case PEventType.paywallResponseLoadNotFound:
        type = EventType.paywallResponseLoadNotFound;
        break;
      case PEventType.paywallResponseLoadFail:
        type = EventType.paywallResponseLoadFail;
        break;
      case PEventType.paywallResponseLoadComplete:
        type = EventType.paywallResponseLoadComplete;
        break;
      case PEventType.paywallWebviewLoadStart:
        type = EventType.paywallWebviewLoadStart;
        break;
      case PEventType.paywallWebviewLoadFail:
        type = EventType.paywallWebviewLoadFail;
        break;
      case PEventType.paywallWebviewLoadComplete:
        type = EventType.paywallWebviewLoadComplete;
        break;
      case PEventType.paywallWebviewLoadTimeout:
        type = EventType.paywallWebviewLoadTimeout;
        break;
      case PEventType.paywallWebviewLoadFallback:
        type = EventType.paywallWebviewLoadFallback;
        break;
      case PEventType.paywallProductsLoadRetry:
        type = EventType.paywallProductsLoadRetry;
        break;
      case PEventType.paywallProductsLoadStart:
        type = EventType.paywallProductsLoadStart;
        break;
      case PEventType.paywallProductsLoadFail:
        type = EventType.paywallProductsLoadFail;
        break;
      case PEventType.paywallProductsLoadComplete:
        type = EventType.paywallProductsLoadComplete;
        break;
      case PEventType.paywallPreloadStart:
        type = EventType.paywallPreloadStart;
        break;
      case PEventType.paywallPreloadComplete:
        type = EventType.paywallPreloadComplete;
        break;
      case PEventType.paywallResourceLoadFail:
        type = EventType.paywallResourceLoadFail;
        break;
      case PEventType.surveyResponse:
        type = EventType.surveyResponse;
        break;
      case PEventType.paywallPresentationRequest:
        type = EventType.paywallPresentationRequest;
        break;
      case PEventType.touchesBegan:
        type = EventType.touchesBegan;
        break;
      case PEventType.surveyClose:
        type = EventType.surveyClose;
        break;
      case PEventType.reset:
        type = EventType.reset;
        break;
      case PEventType.configRefresh:
        type = EventType.configRefresh;
        break;
      case PEventType.customPlacement:
        type = EventType.customPlacement;
        break;
      case PEventType.configAttributes:
        type = EventType.configAttributes;
        break;
      case PEventType.confirmAllAssignments:
        type = EventType.confirmAllAssignments;
        break;
      case PEventType.configFail:
        type = EventType.configFail;
        break;
      case PEventType.adServicesTokenRequestStart:
        type = EventType.adServicesTokenRequestStart;
        break;
      case PEventType.adServicesTokenRequestFail:
        type = EventType.adServicesTokenRequestFail;
        break;
      case PEventType.adServicesTokenRequestComplete:
        type = EventType.adServicesTokenRequestComplete;
        break;
      case PEventType.shimmerViewStart:
        type = EventType.shimmerViewStart;
        break;
      case PEventType.shimmerViewComplete:
        type = EventType.shimmerViewComplete;
        break;
      case PEventType.redemptionStart:
        type = EventType.redemptionStart;
        break;
      case PEventType.redemptionComplete:
        type = EventType.redemptionComplete;
        break;
      case PEventType.redemptionFail:
        type = EventType.redemptionFail;
        break;
      case PEventType.enrichmentStart:
        type = EventType.enrichmentStart;
        break;
      case PEventType.enrichmentFail:
        type = EventType.enrichmentFail;
        break;
      case PEventType.enrichmentComplete:
        type = EventType.enrichmentComplete;
        break;
      case PEventType.networkDecodingFail:
        type = EventType.networkDecodingFail;
        break;
      case PEventType.paywallWebviewProcessTerminated:
        type = EventType.paywallWebviewProcessTerminated;
        break;
      case PEventType.paywallProductsLoadMissingProducts:
        type = EventType.paywallProductsLoadMissingProducts;
        break;
      case PEventType.customerInfoDidChange:
        type = EventType.customerInfoDidChange;
        break;
      case PEventType.integrationAttributes:
        type = EventType.integrationAttributes;
        break;
      case PEventType.reviewRequested:
        type = EventType.reviewRequested;
        break;
      case PEventType.permissionRequested:
        type = EventType.permissionRequested;
        break;
      case PEventType.permissionGranted:
        type = EventType.permissionGranted;
        break;
      case PEventType.permissionDenied:
        type = EventType.permissionDenied;
        break;
      case PEventType.customerCenterOpen:
        type = EventType.customerCenterOpen;
        break;
      case PEventType.customerCenterClose:
        type = EventType.customerCenterClose;
        break;
      case PEventType.customerCenterAction:
        type = EventType.customerCenterAction;
        break;
      case PEventType.customerCenterSurveyResponse:
        type = EventType.customerCenterSurveyResponse;
        break;
      case PEventType.customerCenterRefundRequest:
        type = EventType.customerCenterRefundRequest;
        break;
      case PEventType.teleportOpen:
        type = EventType.teleportOpen;
        break;
      case PEventType.teleportReturn:
        type = EventType.teleportReturn;
        break;
      case PEventType.attributionMatch:
        type = EventType.attributionMatch;
        break;
      case PEventType.reviewGranted:
        type = EventType.reviewGranted;
        break;
      case PEventType.reviewDenied:
        type = EventType.reviewDenied;
        break;
      case PEventType.stripeCheckoutStart:
        type = EventType.stripeCheckoutStart;
        break;
      case PEventType.stripeCheckoutSubmit:
        type = EventType.stripeCheckoutSubmit;
        break;
      case PEventType.stripeCheckoutComplete:
        type = EventType.stripeCheckoutComplete;
        break;
      case PEventType.stripeCheckoutFail:
        type = EventType.stripeCheckoutFail;
        break;
      case PEventType.testModeModalOpen:
        type = EventType.testModeModalOpen;
        break;
      case PEventType.testModeModalClose:
        type = EventType.testModeModalClose;
        break;
      case PEventType.paywallPageView:
        type = EventType.paywallPageView;
        break;
      case PEventType.experimentAssignments:
        type = EventType.experimentAssignments;
    }

    return SuperwallEvent._(
      type: type,
      placementName: eventInfo.placementName,
      deviceAttributes: eventInfo.deviceAttributes,
      params: eventInfo.params,
      deepLinkUrl: eventInfo.deepLinkUrl,
      result: eventInfo.result != null
          ? TriggerResult.fromPTriggerResult(eventInfo.result!)
          : null,
      paywallInfo: eventInfo.paywallInfo != null
          ? PaywallInfo.fromPigeon(eventInfo.paywallInfo!)
          : null,
      transaction: eventInfo.transaction != null
          ? StoreTransaction.fromPigeon(eventInfo.transaction!)
          : null,
      product: eventInfo.product != null
          ? StoreProduct.fromPigeon(eventInfo.product!)
          : null,
      error: eventInfo.error,
      triggeredPlacementName: eventInfo.triggeredPlacementName,
      attempt: eventInfo.attempt?.toString(),
      name: eventInfo.name,
      survey: eventInfo.survey != null
          ? Survey.fromPigeon(eventInfo.survey!)
          : null,
      selectedOption: eventInfo.selectedOption != null
          ? SurveyOption.fromPigeon(eventInfo.selectedOption!)
          : null,
      customResponse: eventInfo.customResponse,
      status: eventInfo.status != null
          ? PaywallPresentationRequestStatus.fromPigeon(eventInfo.status!)
          : null,
      reason: eventInfo.reason != null
          ? PaywallPresentationRequestStatusReason.fromPigeon(eventInfo.reason!)
          : null,
      restoreType: eventInfo.restoreType != null
          ? RestoreType.fromPigeon(eventInfo.restoreType!)
          : null,
      userAttributes: eventInfo.userAttributes,
      token: eventInfo.token,
      pageViewData: eventInfo.pageViewData != null
          ? PageViewData.fromPigeon(eventInfo.pageViewData!)
          : null,
      permissionName: eventInfo.permissionName,
      paywallIdentifier: eventInfo.paywallIdentifier,
      paywallCount: eventInfo.paywallCount,
      transactionType: eventInfo.transactionType != null
          ? TransactionType.fromPigeon(eventInfo.transactionType!)
          : null,
      attributionMatchInfo: eventInfo.attributionMatchInfo != null
          ? AttributionMatchInfo.fromPigeon(eventInfo.attributionMatchInfo!)
          : null,
      customerCenterAction: eventInfo.customerCenterAction != null
          ? CustomerCenterAction.fromPigeon(eventInfo.customerCenterAction!)
          : null,
      customerCenterPathId: eventInfo.customerCenterPathId,
      customerCenterProductId: eventInfo.customerCenterProductId,
      customerCenterSurveyId: eventInfo.customerCenterSurveyId,
      customerCenterSurveyOptionId: eventInfo.customerCenterSurveyOptionId,
      customerCenterRefundStatus: eventInfo.customerCenterRefundStatus != null
          ? CustomerCenterRefundStatus.fromPigeon(
              eventInfo.customerCenterRefundStatus!)
          : null,
      customerCenterScreen: eventInfo.customerCenterScreen != null
          ? CustomerCenterScreenType.fromPigeon(eventInfo.customerCenterScreen!)
          : null,
      customerCenterPresentationStyle:
          eventInfo.customerCenterPresentationStyle != null
              ? CustomerCenterPresentationStyle.fromPigeon(
                  eventInfo.customerCenterPresentationStyle!)
              : null,
      fromCustomerInfo: eventInfo.fromCustomerInfo != null
          ? CustomerInfo.fromPigeon(eventInfo.fromCustomerInfo!)
          : null,
      toCustomerInfo: eventInfo.toCustomerInfo != null
          ? CustomerInfo.fromPigeon(eventInfo.toCustomerInfo!)
          : null,
      resourceUrl: eventInfo.resourceUrl,
      shimmerDuration: eventInfo.shimmerDuration != null
          ? Duration(microseconds: (eventInfo.shimmerDuration! * 1000).round())
          : null,
    );
  }
}
