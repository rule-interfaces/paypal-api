public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPal.Path.V2.Checkout.Order {
    public struct Tracker: Sendable {
        package let contract: PayPalContracts.API
        package let id: String
        package let trackerId: String
    }
}

extension PayPal.Path.V2.Checkout.Order {
    public func tracker(_ trackerId: String) -> PayPal.Path.V2.Checkout.Order.Tracker { .init(contract: contract, id: id, trackerId: trackerId) }
}

extension PayPal.Path.V2.Checkout.Order.Tracker {
    public func update(_ headers: PayPalContracts.API.V2.Checkout.Orders.Trackers.Request.UpdateHeaders, _ request: [PayPal.Patch]) async throws(PayPal.Failure) {
        try await self.contract.v2.checkout.orders.trackers.update(id: self.id, trackerId: self.trackerId, headers, request)
    }
}
