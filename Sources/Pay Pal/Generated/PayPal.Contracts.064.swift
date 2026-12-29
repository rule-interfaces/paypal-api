public import Pay_Pal_Types

extension PayPal.Path.V2.Checkout.Order {
    public struct Trackers: Sendable {
        package let contract: PayPalContracts.API
        package let id: String
    }
}

extension PayPal.Path.V2.Checkout.Order {
    public var trackers: PayPal.Path.V2.Checkout.Order.Trackers { .init(contract: contract, id: id) }
}
