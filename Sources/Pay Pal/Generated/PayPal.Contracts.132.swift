public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPal.Path.V1.Notifications {
    public struct Webhook: Sendable {
        package let contract: PayPalContracts.API
        package let webhookId: String
    }
}

extension PayPal.Path.V1.Notifications {
    public func webhook(_ webhookId: String) -> PayPal.Path.V1.Notifications.Webhook { .init(contract: contract, webhookId: webhookId) }
}

extension PayPal.Path.V1.Notifications.Webhook {
    public func get() async throws(PayPal.Failure) -> PayPal.Webhook { try await self.contract.v1.notifications.webhooks.get(webhookId: self.webhookId) }

    public func update(_ request: [PayPal.Patch]) async throws(PayPal.Failure) -> PayPal.Webhook { try await self.contract.v1.notifications.webhooks.update(webhookId: self.webhookId, request) }

    public func delete() async throws(PayPal.Failure) { try await self.contract.v1.notifications.webhooks.delete(webhookId: self.webhookId) }
}
