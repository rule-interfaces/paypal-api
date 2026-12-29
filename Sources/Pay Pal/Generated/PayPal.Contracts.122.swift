public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPal.Path.V1.Shipping {
    public struct TrackersBatch: Sendable {
        package let contract: PayPalContracts.API
    }
}

extension PayPal.Path.V1.Shipping {
    public var trackersBatch: PayPal.Path.V1.Shipping.TrackersBatch { .init(contract: contract) }
}

extension PayPal.Path.V1.Shipping.TrackersBatch {
    public func create(trackers: [PayPal.TrackingTracker]? = nil, links: [PayPal.VaultLinkDescription]? = nil) async throws(PayPal.Failure) -> PayPal.BatchTrackerCollection {
        try await self.contract.v1.shipping.trackersBatch.create(PayPalContracts.API.V1.Shipping.TrackersBatch.Request.Create(trackers: trackers, links: links))
    }
}
