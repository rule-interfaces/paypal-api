public import PayPal_Types

extension PayPal.Path.V2.Payments {
    public struct Refunds: Sendable {
        package let contract: PayPalContracts.API
    }
}

extension PayPal.Path.V2.Payments {
    public var refunds: PayPal.Path.V2.Payments.Refunds { .init(contract: contract) }
}
