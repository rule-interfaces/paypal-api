public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPal.Path.V1.Notifications.Webhook {
    public struct EventTypes: Sendable {
        package let contract: PayPalContracts.API
        package let webhookId: String
    }
}

extension PayPal.Path.V1.Notifications.Webhook {
    public var eventTypes: PayPal.Path.V1.Notifications.Webhook.EventTypes { .init(contract: contract, webhookId: webhookId) }
}

extension PayPal.Path.V1.Notifications.Webhook.EventTypes {
    public func list() async throws(PayPal.Failure) -> PayPal.EventTypeList { try await self.contract.v1.notifications.webhooks.eventTypes.list(webhookId: self.webhookId) }
}
