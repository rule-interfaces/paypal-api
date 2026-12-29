public import Pay_Pal_Types

extension PayPal.Path.V1.Notifications {
    public struct WebhooksLookup: Sendable {
        package let contract: PayPalContracts.API
    }
}

extension PayPal.Path.V1.Notifications {
    public var webhooksLookup: PayPal.Path.V1.Notifications.WebhooksLookup { .init(contract: contract) }
}

extension PayPal.Path.V1.Notifications.WebhooksLookup {
    public func list() async throws(PayPal.Failure) -> PayPal.WebhookLookupList { try await self.contract.v1.notifications.webhooksLookup.list() }

    public func create() async throws(PayPal.Failure) -> PayPal.WebhooksLookup { try await self.contract.v1.notifications.webhooksLookup.create() }
}
