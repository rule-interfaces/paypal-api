public import Coder
public import IETF_RFC_3986
public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPal.Path.V1.Notifications {
    public struct SimulateEvent: Sendable {
        package let contract: PayPalContracts.API
    }
}

extension PayPal.Path.V1.Notifications {
    public var simulateEvent: PayPal.Path.V1.Notifications.SimulateEvent { .init(contract: contract) }
}

extension PayPal.Path.V1.Notifications.SimulateEvent {
    public func simulate(eventType: String, webhookId: String? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, resourceVersion: String? = nil) async throws(PayPal.Failure) -> PayPal.Event {
        try await self.contract.v1.notifications.simulateEvent.simulate(
            PayPalContracts.API.V1.Notifications.SimulateEvent.Request.Simulate(eventType: eventType, webhookId: webhookId, url: url, resourceVersion: resourceVersion)
        )
    }
}
