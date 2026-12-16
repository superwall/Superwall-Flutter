package com.superwall.superwallkit_flutter

import PEventType
import PHoldoutTriggerResult
import com.superwall.sdk.analytics.superwall.SuperwallEvent
import com.superwall.sdk.analytics.superwall.SuperwallEventInfo
import com.superwall.sdk.models.triggers.Experiment
import com.superwall.sdk.models.triggers.TriggerResult
import com.superwall.superwallkit_flutter.utils.EventMapper
import kotlin.test.Test
import kotlin.test.assertEquals
import kotlin.test.assertIs

class EventMapperTest {
    @Test
    fun `triggerFire forwards params for a holdout assignment`() {
        val experiment = Experiment(
            id = "exp-1",
            groupId = "group-1",
            variant = Experiment.Variant(
                id = "variant-1",
                type = Experiment.Variant.VariantType.HOLDOUT,
                paywallId = null,
            ),
        )
        val params = mapOf<String, Any>(
            "experiment_id" to "exp-1",
            "variant_id" to "variant-1",
            "placement_name" to "campaign_trigger",
        )

        val mapped = EventMapper.toPigeonEventInfo(
            SuperwallEventInfo(
                event = SuperwallEvent.TriggerFire(
                    placementName = "campaign_trigger",
                    result = TriggerResult.Holdout(experiment),
                ),
                params = params,
            ),
        )

        assertEquals(PEventType.TRIGGER_FIRE, mapped.eventType)
        assertEquals("campaign_trigger", mapped.placementName)
        assertIs<PHoldoutTriggerResult>(mapped.result)
        assertEquals<Map<String, Any>?>(params, mapped.params?.mapValues { it.value as Any })
    }
}
