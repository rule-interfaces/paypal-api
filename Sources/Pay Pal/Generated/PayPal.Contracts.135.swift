public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPal.Path.V1.Notifications {
    public struct Event: Sendable {
        package let contract: PayPalContracts.API
        package let eventId: String
    }
}

extension PayPal.Path.V1.Notifications {
    public func event(_ eventId: String) -> PayPal.Path.V1.Notifications.Event { .init(contract: contract, eventId: eventId) }
}

extension PayPal.Path.V1.Notifications.Event {
    public func get() async throws(PayPal.Failure) -> PayPal.Event { try await self.contract.v1.notifications.webhooksEvents.get(eventId: self.eventId) }

    public func resend(webhookIds: [String]? = nil) async throws(PayPal.Failure) -> PayPal.Event {
        try await self.contract.v1.notifications.webhooksEvents.resend(eventId: self.eventId, PayPalContracts.API.V1.Notifications.WebhooksEvents.Request.Resend(webhookIds: webhookIds))
    }
}
