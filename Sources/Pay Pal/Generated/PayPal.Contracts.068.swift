public import Pay_Pal_Types

extension PayPal.Path.V2.Payments {
    public struct Captures: Sendable {
        package let contract: PayPalContracts.API
    }
}

extension PayPal.Path.V2.Payments {
    public var captures: PayPal.Path.V2.Payments.Captures { .init(contract: contract) }
}
