public import Pay_Pal_Types

extension PayPal.Path.V2.Payments {
    public struct Refunds: Sendable {
        package let contract: PayPalContracts.API
    }
}

extension PayPal.Path.V2.Payments {
    public var refunds: PayPal.Path.V2.Payments.Refunds { .init(contract: contract) }
}
