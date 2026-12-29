public import Pay_Pal_Types

extension PayPal.Path.V1.Notifications {
    public struct WebhooksEvents: Sendable {
        package let contract: PayPalContracts.API
    }
}

extension PayPal.Path.V1.Notifications {
    public var webhooksEvents: PayPal.Path.V1.Notifications.WebhooksEvents { .init(contract: contract) }
}

extension PayPal.Path.V1.Notifications.WebhooksEvents {
    public func list(
        pageSize: Int64? = nil,
        startTime: String? = nil,
        endTime: String? = nil,
        transactionId: String? = nil,
        eventType: String? = nil
    ) async throws(PayPal.Failure) -> PayPal.EventList {
        try await self.contract.v1.notifications.webhooksEvents.list(
            PayPalContracts.API.V1.Notifications.WebhooksEvents.Request.ListQuery(pageSize: pageSize, startTime: startTime, endTime: endTime, transactionId: transactionId, eventType: eventType)
        )
    }
}
