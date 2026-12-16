package com.superwall.superwallkit_flutter.utils

import PAttributionMatchInfo
import PCustomerCenterScreenType
import PPageViewData
import PSuperwallEventInfo
import PSurveyOption
import com.superwall.sdk.analytics.superwall.AttributionMatchInfo
import com.superwall.sdk.customercenter.CustomerCenterScreenType
import com.superwall.sdk.analytics.superwall.SuperwallEvent
import com.superwall.sdk.analytics.superwall.SuperwallEventInfo
import com.superwall.superwallkit_flutter.json.pigeonify
import com.superwall.superwallkit_flutter.utils.CustomerCenterMapper.toPigeon
import pigeonify

/**
 * Utility class for mapping between PSuperwallEventInfoPigeon and SDK's SuperwallEventInfo
 */
class EventMapper {
    companion object {
        /**
         * Converts SDK's SuperwallEventInfo to PSuperwallEventInfoPigeon
         */
        fun toPigeonEventInfo(eventInfo: SuperwallEventInfo): PSuperwallEventInfo {
            val params = mapParamsForDart(eventInfo.params)
            return when (val event = eventInfo.event) {
                is SuperwallEvent.FirstSeen -> PSuperwallEventInfo(eventType = PEventType.FIRST_SEEN, params = params)
                is SuperwallEvent.AppOpen -> PSuperwallEventInfo(eventType = PEventType.APP_OPEN, params = params)
                is SuperwallEvent.AppLaunch -> PSuperwallEventInfo(eventType = PEventType.APP_LAUNCH, params = params)
                is SuperwallEvent.IdentityAlias -> PSuperwallEventInfo(eventType = PEventType.IDENTITY_ALIAS, params = params)
                is SuperwallEvent.AppInstall -> PSuperwallEventInfo(eventType = PEventType.APP_INSTALL, params = params)
                is SuperwallEvent.SessionStart -> PSuperwallEventInfo(eventType = PEventType.SESSION_START, params = params)
                is SuperwallEvent.ConfigAttributes -> PSuperwallEventInfo(eventType = PEventType.CONFIG_ATTRIBUTES, params = params)
                is SuperwallEvent.DeviceAttributes ->
                    PSuperwallEventInfo(
                        eventType = PEventType.DEVICE_ATTRIBUTES,
                        deviceAttributes = event.attributes,
                        params = params,
                    )

                is SuperwallEvent.IntegrationAttributes ->
                    PSuperwallEventInfo(
                        eventType = PEventType.INTEGRATION_ATTRIBUTES,
                        integrationAttributes = mapParamsForDart(event.audienceFilterParams),
                        params = params,
                    )

                is SuperwallEvent.SubscriptionStatusDidChange -> PSuperwallEventInfo(eventType = PEventType.SUBSCRIPTION_STATUS_DID_CHANGE, params = params)
                is SuperwallEvent.AppClose -> PSuperwallEventInfo(eventType = PEventType.APP_CLOSE, params = params)
                is SuperwallEvent.DeepLink ->
                    PSuperwallEventInfo(
                        eventType = PEventType.DEEP_LINK,
                        deepLinkUrl = event.uri.toString(),
                        params = params,
                    )

                is SuperwallEvent.TriggerFire ->
                    PSuperwallEventInfo(
                        eventType = PEventType.TRIGGER_FIRE,
                        placementName = event.placementName,
                        result = event.result.pigeonify(),
                        params = params,
                    )

                is SuperwallEvent.PaywallOpen ->
                    PSuperwallEventInfo(
                        eventType = PEventType.PAYWALL_OPEN,
                        paywallInfo = event.paywallInfo.let { PaywallInfoMapper.toPPaywallInfo(it) },
                        params = params,
                    )

                is SuperwallEvent.PaywallPageView ->
                    PSuperwallEventInfo(
                        eventType = PEventType.PAYWALL_PAGE_VIEW,
                        paywallInfo = event.paywallInfo.let { PaywallInfoMapper.toPPaywallInfo(it) },
                        pageViewData =
                            PPageViewData(
                                pageNodeId = event.data.pageNodeId,
                                flowPosition = event.data.flowPosition.toLong(),
                                pageName = event.data.pageName,
                                navigationNodeId = event.data.navigationNodeId,
                                previousPageNodeId = event.data.previousPageNodeId,
                                previousFlowPosition = event.data.previousFlowPosition?.toLong(),
                                navigationType = event.data.navigationType,
                                timeOnPreviousPageMs = event.data.timeOnPreviousPageMs?.toLong(),
                            ),
                        params = params,
                    )

                is SuperwallEvent.PaywallClose ->
                    PSuperwallEventInfo(
                        eventType = PEventType.PAYWALL_CLOSE,
                        paywallInfo = event.paywallInfo.let { PaywallInfoMapper.toPPaywallInfo(it) },
                        params = params,
                    )

                is SuperwallEvent.PaywallDecline ->
                    PSuperwallEventInfo(
                        eventType = PEventType.PAYWALL_DECLINE,
                        paywallInfo = event.paywallInfo.let { PaywallInfoMapper.toPPaywallInfo(it) },
                        params = params,
                    )

                is SuperwallEvent.TransactionStart ->
                    PSuperwallEventInfo(
                        eventType = PEventType.TRANSACTION_START,
                        product = event.product.pigeonify(),
                        paywallInfo = event.paywallInfo.let { PaywallInfoMapper.toPPaywallInfo(it) },
                        params = params,
                    )

                is SuperwallEvent.TransactionFail ->
                    PSuperwallEventInfo(
                        eventType = PEventType.TRANSACTION_FAIL,
                        error = event.error.message,
                        paywallInfo = event.paywallInfo.let { PaywallInfoMapper.toPPaywallInfo(it) },
                        params = params,
                    )

                is SuperwallEvent.TransactionAbandon ->
                    PSuperwallEventInfo(
                        eventType = PEventType.TRANSACTION_ABANDON,
                        product = event.product.pigeonify(),
                        paywallInfo = event.paywallInfo.let { PaywallInfoMapper.toPPaywallInfo(it) },
                        params = params,
                    )

                is SuperwallEvent.TransactionComplete ->
                    PSuperwallEventInfo(
                        eventType = PEventType.TRANSACTION_COMPLETE,
                        transaction = event.transaction?.pigeonify(),
                        product = event.product.pigeonify(),
                        paywallInfo = event.paywallInfo.let { PaywallInfoMapper.toPPaywallInfo(it) },
                        params = params,
                    )

                is SuperwallEvent.SubscriptionStart ->
                    PSuperwallEventInfo(
                        eventType = PEventType.SUBSCRIPTION_START,
                        product = event.product.pigeonify(),
                        paywallInfo = event.paywallInfo.let { PaywallInfoMapper.toPPaywallInfo(it) },
                        params = params,
                    )

                is SuperwallEvent.FreeTrialStart ->
                    PSuperwallEventInfo(
                        eventType = PEventType.FREE_TRIAL_START,
                        product = event.product.pigeonify(),
                        paywallInfo = event.paywallInfo.let { PaywallInfoMapper.toPPaywallInfo(it) },
                        params = params,
                    )

                is SuperwallEvent.TransactionRestore ->
                    PSuperwallEventInfo(
                        eventType = PEventType.TRANSACTION_RESTORE,
                        restoreType = event.restoreType.pigeonify(),
                        paywallInfo = event.paywallInfo.let { PaywallInfoMapper.toPPaywallInfo(it) },
                        params = params,
                    )

                is SuperwallEvent.Restore.Start -> PSuperwallEventInfo(eventType = PEventType.RESTORE_START, params = params)
                is SuperwallEvent.Restore.Fail ->
                    PSuperwallEventInfo(
                        eventType = PEventType.RESTORE_FAIL,
                        message = event.reason,
                        params = params,
                    )

                is SuperwallEvent.Restore.Complete -> PSuperwallEventInfo(eventType = PEventType.RESTORE_COMPLETE, params = params)
                is SuperwallEvent.TransactionTimeout ->
                    PSuperwallEventInfo(
                        eventType = PEventType.TRANSACTION_TIMEOUT,
                        paywallInfo = event.paywallInfo.let { PaywallInfoMapper.toPPaywallInfo(it) },
                        params = params,
                    )

                is SuperwallEvent.UserAttributes ->
                    PSuperwallEventInfo(
                        eventType = PEventType.USER_ATTRIBUTES,
                        userAttributes = event.attributes,
                        params = params,
                    )

                is SuperwallEvent.NonRecurringProductPurchase ->
                    PSuperwallEventInfo(
                        eventType = PEventType.NON_RECURRING_PRODUCT_PURCHASE,
                        product = event.product.pigeonify(),
                        paywallInfo = event.paywallInfo.let { PaywallInfoMapper.toPPaywallInfo(it) },
                        params = params,
                    )

                is SuperwallEvent.PaywallResponseLoadStart ->
                    PSuperwallEventInfo(
                        eventType = PEventType.PAYWALL_RESPONSE_LOAD_START,
                        triggeredPlacementName = event.triggeredPlacementName,
                        params = params,
                    )

                is SuperwallEvent.PaywallResponseLoadNotFound ->
                    PSuperwallEventInfo(
                        eventType = PEventType.PAYWALL_RESPONSE_LOAD_NOT_FOUND,
                        triggeredPlacementName = event.triggeredPlacementName,
                        params = params,
                    )

                is SuperwallEvent.PaywallResponseLoadFail ->
                    PSuperwallEventInfo(
                        eventType = PEventType.PAYWALL_RESPONSE_LOAD_FAIL,
                        triggeredPlacementName = event.triggeredPlacementName,
                        params = params,
                    )

                is SuperwallEvent.PaywallResponseLoadComplete ->
                    PSuperwallEventInfo(
                        eventType = PEventType.PAYWALL_RESPONSE_LOAD_COMPLETE,
                        triggeredPlacementName = event.triggeredPlacementName,
                        paywallInfo = event.paywallInfo.let { PaywallInfoMapper.toPPaywallInfo(it) },
                        params = params,
                    )

                is SuperwallEvent.PaywallWebviewLoadStart ->
                    PSuperwallEventInfo(
                        eventType = PEventType.PAYWALL_WEBVIEW_LOAD_START,
                        paywallInfo = event.paywallInfo.let { PaywallInfoMapper.toPPaywallInfo(it) },
                        params = params,
                    )

                is SuperwallEvent.PaywallWebviewLoadFail ->
                    PSuperwallEventInfo(
                        eventType = PEventType.PAYWALL_WEBVIEW_LOAD_FAIL,
                        error = event.errorMessage.toString(),
                        paywallInfo = event.paywallInfo.let { PaywallInfoMapper.toPPaywallInfo(it) },
                        params = params,
                    )

                is SuperwallEvent.PaywallWebviewLoadComplete ->
                    PSuperwallEventInfo(
                        eventType = PEventType.PAYWALL_WEBVIEW_LOAD_COMPLETE,
                        paywallInfo = event.paywallInfo.let { PaywallInfoMapper.toPPaywallInfo(it) },
                        params = params,
                    )

                is SuperwallEvent.PaywallWebviewLoadTimeout ->
                    PSuperwallEventInfo(
                        eventType = PEventType.PAYWALL_WEBVIEW_LOAD_TIMEOUT,
                        paywallInfo = event.paywallInfo.let { PaywallInfoMapper.toPPaywallInfo(it) },
                        params = params,
                    )

                is SuperwallEvent.PaywallWebviewLoadFallback ->
                    PSuperwallEventInfo(
                        eventType = PEventType.PAYWALL_WEBVIEW_LOAD_FALLBACK,
                        paywallInfo = event.paywallInfo.let { PaywallInfoMapper.toPPaywallInfo(it) },
                        params = params,
                    )

                is SuperwallEvent.PaywallProductsLoadStart ->
                    PSuperwallEventInfo(
                        eventType = PEventType.PAYWALL_PRODUCTS_LOAD_START,
                        triggeredPlacementName = event.triggeredPlacementName,
                        paywallInfo = event.paywallInfo.let { PaywallInfoMapper.toPPaywallInfo(it) },
                        params = params,
                    )

                is SuperwallEvent.PaywallProductsLoadFail ->
                    PSuperwallEventInfo(
                        eventType = PEventType.PAYWALL_PRODUCTS_LOAD_FAIL,
                        error = event.errorMessage,
                        triggeredPlacementName = event.triggeredPlacementName,
                        paywallInfo = event.paywallInfo.let { PaywallInfoMapper.toPPaywallInfo(it) },
                        params = params,
                    )

                is SuperwallEvent.PaywallProductsLoadComplete ->
                    PSuperwallEventInfo(
                        eventType = PEventType.PAYWALL_PRODUCTS_LOAD_COMPLETE,
                        triggeredPlacementName = event.triggeredPlacementName,
                        paywallInfo = event.paywallInfo.let { PaywallInfoMapper.toPPaywallInfo(it) },
                        params = params,
                    )

                is SuperwallEvent.PaywallPreloadStart ->
                    PSuperwallEventInfo(
                        eventType = PEventType.PAYWALL_PRELOAD_START,
                        paywallCount = event.paywallCount.toLong(),
                        params = params,
                    )

                is SuperwallEvent.PaywallPreloadComplete ->
                    PSuperwallEventInfo(
                        eventType = PEventType.PAYWALL_PRELOAD_COMPLETE,
                        paywallCount = event.paywallCount.toLong(),
                        params = params,
                    )

                is SuperwallEvent.PaywallResourceLoadFail ->
                    PSuperwallEventInfo(
                        eventType = PEventType.PAYWALL_RESOURCE_LOAD_FAIL,
                        error = event.error,
                        resourceUrl = event.url,
                        params = params,
                    )

                is SuperwallEvent.PaywallPresentationRequest ->
                    PSuperwallEventInfo(
                        eventType = PEventType.PAYWALL_PRESENTATION_REQUEST,
                        status = event.status.pigeonify(),
                        reason = event.reason?.pigeonify(),
                        params = params,
                    )

                is SuperwallEvent.SurveyResponse ->
                    PSuperwallEventInfo(
                        eventType = PEventType.SURVEY_RESPONSE,
                        survey = event.survey.pigeonify(),
                        selectedOption = PSurveyOption(
                            event.selectedOption.id,
                            event.selectedOption.title
                        ),
                        customResponse = event.customResponse,
                        paywallInfo = event.paywallInfo.let { PaywallInfoMapper.toPPaywallInfo(it) },
                        params = params,
                    )

                is SuperwallEvent.SurveyClose -> PSuperwallEventInfo(eventType = PEventType.SURVEY_CLOSE, params = params)
                is SuperwallEvent.ConfigRefresh -> PSuperwallEventInfo(eventType = PEventType.CONFIG_REFRESH, params = params)
                is SuperwallEvent.ConfigFail -> PSuperwallEventInfo(eventType = PEventType.CONFIG_FAIL, params = params)
                is SuperwallEvent.ConfirmAllAssignments -> PSuperwallEventInfo(eventType = PEventType.CONFIRM_ALL_ASSIGNMENTS, params = params)
                is SuperwallEvent.Reset -> PSuperwallEventInfo(eventType = PEventType.RESET, params = params)
                is SuperwallEvent.CustomPlacement ->
                    PSuperwallEventInfo(
                        eventType = PEventType.CUSTOM_PLACEMENT,
                        name = event.placementName,
                        params = mapParamsForDart(event.params),
                        paywallInfo = event.paywallInfo?.let { PaywallInfoMapper.toPPaywallInfo(it) },
                    )

                is SuperwallEvent.ShimmerViewStart -> PSuperwallEventInfo(eventType = PEventType.SHIMMER_VIEW_START, params = params)
                is SuperwallEvent.ShimmerViewComplete ->
                    PSuperwallEventInfo(
                        eventType = PEventType.SHIMMER_VIEW_COMPLETE,
                        // The native SDK reports this value in milliseconds already.
                        shimmerDuration = event.duration,
                        params = params,
                    )

                is SuperwallEvent.RedemptionStart -> PSuperwallEventInfo(eventType = PEventType.REDEMPTION_START, params = params)
                is SuperwallEvent.RedemptionComplete -> PSuperwallEventInfo(eventType = PEventType.REDEMPTION_COMPLETE, params = params)
                is SuperwallEvent.RedemptionFail ->
                    PSuperwallEventInfo(
                        eventType = PEventType.REDEMPTION_FAIL,
                        error = event.rawName,
                        params = params,
                    )

                is SuperwallEvent.EnrichmentStart -> PSuperwallEventInfo(eventType = PEventType.ENRICHMENT_START, params = params)
                is SuperwallEvent.EnrichmentFail -> PSuperwallEventInfo(eventType = PEventType.ENRICHMENT_FAIL, params = params)
                is SuperwallEvent.EnrichmentComplete ->
                    PSuperwallEventInfo(
                        eventType = PEventType.ENRICHMENT_COMPLETE,
                        userEnrichment = mapNullableParamsForDart(event.userEnrichment),
                        deviceEnrichment = mapNullableParamsForDart(event.deviceEnrichment),
                        params = params,
                    )

                is SuperwallEvent.ReviewRequested ->
                    PSuperwallEventInfo(
                        eventType = PEventType.REVIEW_REQUESTED,
                        reviewRequestedCount = event.count.toLong(),
                        params = params,
                    )

                is SuperwallEvent.ReviewGranted ->
                    PSuperwallEventInfo(
                        eventType = PEventType.REVIEW_GRANTED,
                        reviewRequestedCount = event.count.toLong(),
                        params = params,
                    )

                is SuperwallEvent.ReviewDenied ->
                    PSuperwallEventInfo(
                        eventType = PEventType.REVIEW_DENIED,
                        reviewRequestedCount = event.count.toLong(),
                        params = params,
                    )

                is SuperwallEvent.CustomerInfoDidChange ->
                    PSuperwallEventInfo(
                        eventType = PEventType.CUSTOMER_INFO_DID_CHANGE,
                        fromCustomerInfo = CustomerInfoMapper.toPigeon(event.from),
                        toCustomerInfo = CustomerInfoMapper.toPigeon(event.to),
                        params = params,
                    )

                is SuperwallEvent.TestModeModalOpen -> PSuperwallEventInfo(eventType = PEventType.TEST_MODE_MODAL_OPEN, params = params)
                is SuperwallEvent.TestModeModalClose -> PSuperwallEventInfo(eventType = PEventType.TEST_MODE_MODAL_CLOSE, params = params)
                is SuperwallEvent.PermissionRequested ->
                    PSuperwallEventInfo(
                        eventType = PEventType.PERMISSION_REQUESTED,
                        permissionName = event.permissionName,
                        paywallIdentifier = event.paywallIdentifier,
                        params = params,
                    )

                is SuperwallEvent.PermissionGranted ->
                    PSuperwallEventInfo(
                        eventType = PEventType.PERMISSION_GRANTED,
                        permissionName = event.permissionName,
                        paywallIdentifier = event.paywallIdentifier,
                        params = params,
                    )

                is SuperwallEvent.PermissionDenied ->
                    PSuperwallEventInfo(
                        eventType = PEventType.PERMISSION_DENIED,
                        permissionName = event.permissionName,
                        paywallIdentifier = event.paywallIdentifier,
                        params = params,
                    )

                is SuperwallEvent.CustomerCenterOpen ->
                    PSuperwallEventInfo(
                        eventType = PEventType.CUSTOMER_CENTER_OPEN,
                        customerCenterScreen =
                            when (event.screen) {
                                CustomerCenterScreenType.MANAGEMENT -> PCustomerCenterScreenType.MANAGEMENT
                                CustomerCenterScreenType.NO_PURCHASES -> PCustomerCenterScreenType.NO_PURCHASES
                            },
                        params = params,
                    )

                is SuperwallEvent.CustomerCenterClose -> PSuperwallEventInfo(eventType = PEventType.CUSTOMER_CENTER_CLOSE, params = params)
                is SuperwallEvent.CustomerCenterAction ->
                    PSuperwallEventInfo(
                        eventType = PEventType.CUSTOMER_CENTER_ACTION,
                        customerCenterAction = event.action.toPigeon(),
                        customerCenterPathId = event.pathId,
                        customerCenterProductId = event.productId,
                        params = params,
                    )

                is SuperwallEvent.CustomerCenterSurveyResponse ->
                    PSuperwallEventInfo(
                        eventType = PEventType.CUSTOMER_CENTER_SURVEY_RESPONSE,
                        customerCenterAction = event.action.toPigeon(),
                        customerCenterPathId = event.pathId,
                        customerCenterProductId = event.productId,
                        customerCenterSurveyId = event.surveyId,
                        customerCenterSurveyOptionId = event.optionId,
                        params = params,
                    )

                is SuperwallEvent.CustomerCenterRefundRequest ->
                    PSuperwallEventInfo(
                        eventType = PEventType.CUSTOMER_CENTER_REFUND_REQUEST,
                        customerCenterProductId = event.productId,
                        customerCenterRefundStatus = event.status.toPigeon(),
                        params = params,
                    )


                is SuperwallEvent.StripeCheckoutStart ->
                    PSuperwallEventInfo(
                        eventType = PEventType.STRIPE_CHECKOUT_START,
                        paywallInfo = PaywallInfoMapper.toPPaywallInfo(event.paywallInfo),
                        params = params,
                    )

                is SuperwallEvent.StripeCheckoutSubmit ->
                    PSuperwallEventInfo(
                        eventType = PEventType.STRIPE_CHECKOUT_SUBMIT,
                        paywallInfo = PaywallInfoMapper.toPPaywallInfo(event.paywallInfo),
                        params = params,
                    )

                is SuperwallEvent.StripeCheckoutComplete ->
                    PSuperwallEventInfo(
                        eventType = PEventType.STRIPE_CHECKOUT_COMPLETE,
                        paywallInfo = PaywallInfoMapper.toPPaywallInfo(event.paywallInfo),
                        params = params,
                    )

                is SuperwallEvent.StripeCheckoutFail ->
                    PSuperwallEventInfo(
                        eventType = PEventType.STRIPE_CHECKOUT_FAIL,
                        paywallInfo = PaywallInfoMapper.toPPaywallInfo(event.paywallInfo),
                        params = params,
                    )

                is SuperwallEvent.TeleportOpen ->
                    PSuperwallEventInfo(
                        eventType = PEventType.TELEPORT_OPEN,
                        paywallInfo = PaywallInfoMapper.toPPaywallInfo(event.paywallInfo),
                        params = params,
                    )

                is SuperwallEvent.AttributionMatch ->
                    PSuperwallEventInfo(
                        eventType = PEventType.ATTRIBUTION_MATCH,
                        attributionMatchInfo =
                            PAttributionMatchInfo(
                                provider = event.info.provider.rawName,
                                matched = event.info.matched,
                                source = event.info.source,
                                confidence = event.info.confidence?.rawName,
                                matchScore = event.info.matchScore,
                                reason = event.info.reason,
                            ),
                        params = (params ?: emptyMap()) + attributionMatchParams(event.info),
                    )

                else -> PSuperwallEventInfo(
                    eventType = PEventType.CUSTOM_PLACEMENT,
                    name = event.rawName,
                    params = params
                )
            }
        }

        /**
         * The match result as the native SDK tracks it, so Dart gets it whatever
         * the event's own params contain.
         */
        private fun attributionMatchParams(info: AttributionMatchInfo): Map<String, Object> =
            mapParamsForDart(
                listOfNotNull(
                    "provider" to info.provider.rawName,
                    "matched" to info.matched,
                    info.source?.let { "source" to it },
                    info.confidence?.let { "confidence" to it.rawName },
                    info.matchScore?.let { "match_score" to it },
                    info.reason?.let { "reason" to it },
                ).toMap(),
            ) ?: emptyMap()

        /**
         * Like [mapParamsForDart], dropping the entries whose value is `null`.
         */
        private fun mapNullableParamsForDart(params: Map<String, Any?>): Map<String, Object>? =
            mapParamsForDart(
                params.mapNotNull { (key, value) -> value?.let { key to it } }.toMap(),
            )

        /**
         * Maps Map<String, Any?> to Map<String, Object> for use in Dart
         * Handles all basic types, maps, and lists recursively
         */
        fun mapParamsForDart(params: Map<String, Any>?): Map<String, Object>? {
            if (params == null) return null
            
            return params.mapValues { (_, value) ->
                mapValueForDart(value)
            }
        }

        /**
         * Recursively maps any value to Object for use in Dart
         */
        private fun mapValueForDart(value: Any): Object {
            return when (value) {
                is String -> value as Object
                is Boolean -> value as Object
                is Int -> value as Object
                is Long -> value as Object
                is Float -> value as Object
                is Double -> value as Object
                is Map<*, *> -> {
                    @Suppress("UNCHECKED_CAST")
                    val stringMap = value.filter { it.value != null } as? Map<String, Any>
                    if (stringMap != null) {
                        mapParamsForDart(stringMap as Map<String, Any>) as Object
                    } else {
                        // Handle non-string key maps by converting to string keys
                        value.filter { it.value !=null } .mapKeys { it.key?.toString() ?: "null" }.mapValues { mapValueForDart(it.value!!) } as Object
                    }
                }
                is List<*> -> {
                    value.filterNotNull().map { mapValueForDart(it) } as Object
                }
                is Array<*> -> {
                    value.filterNotNull().map { mapValueForDart(it) } as Object
                }
                else -> value.toString() as Object
            }
        }
    }
}
