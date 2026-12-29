public import Pay_Pal_Types

extension PayPal.Path.V1.Notifications {
    public struct WebhookLookup: Sendable {
        package let contract: PayPalContracts.API
        package let webhookLookupId: String
    }
}

extension PayPal.Path.V1.Notifications {
    public func webhookLookup(_ webhookLookupId: String) -> PayPal.Path.V1.Notifications.WebhookLookup { .init(contract: contract, webhookLookupId: webhookLookupId) }
}

extension PayPal.Path.V1.Notifications.WebhookLookup {
    public func get() async throws(PayPal.Failure) -> PayPal.WebhooksLookup { try await self.contract.v1.notifications.webhooksLookup.get(webhookLookupId: self.webhookLookupId) }

    public func delete() async throws(PayPal.Failure) { try await self.contract.v1.notifications.webhooksLookup.delete(webhookLookupId: self.webhookLookupId) }
}
