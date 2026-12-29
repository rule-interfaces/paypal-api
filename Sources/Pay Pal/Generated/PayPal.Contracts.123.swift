public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPal.Path.V1.Shipping {
    public struct Trackers: Sendable {
        package let contract: PayPalContracts.API
    }
}

extension PayPal.Path.V1.Shipping {
    public var trackers: PayPal.Path.V1.Shipping.Trackers { .init(contract: contract) }
}

extension PayPal.Path.V1.Shipping.Trackers {
    public func list(transactionId: String, trackingNumber: String? = nil, accountId: String? = nil) async throws(PayPal.Failure) -> PayPal.TrackingTracker {
        try await self.contract.v1.shipping.trackers.list(
            PayPalContracts.API.V1.Shipping.Trackers.Request.ListQuery(transactionId: transactionId, trackingNumber: trackingNumber, accountId: accountId)
        )
    }

    public func create(trackers: [PayPal.TrackingTracker]? = nil, links: [PayPal.VaultLinkDescription]? = nil) async throws(PayPal.Failure) -> PayPal.TrackerIdentifierCollection {
        try await self.contract.v1.shipping.trackers.create(PayPalContracts.API.V1.Shipping.Trackers.Request.Create(trackers: trackers, links: links))
    }
}
