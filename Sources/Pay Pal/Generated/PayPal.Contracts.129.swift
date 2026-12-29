public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPal.Path.V1.Notifications {
    public struct WebhooksEventTypes: Sendable {
        package let contract: PayPalContracts.API
    }
}

extension PayPal.Path.V1.Notifications {
    public var webhooksEventTypes: PayPal.Path.V1.Notifications.WebhooksEventTypes { .init(contract: contract) }
}

extension PayPal.Path.V1.Notifications.WebhooksEventTypes {
    public func list() async throws(PayPal.Failure) -> PayPal.EventTypeList { try await self.contract.v1.notifications.webhooksEventTypes.list() }
}
