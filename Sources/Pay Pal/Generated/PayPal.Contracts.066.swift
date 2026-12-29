public import Pay_Pal_Types

extension PayPal.Path.V2 {
    public struct Payments: Sendable {
        package let contract: PayPalContracts.API
    }
}

extension PayPal.Path.V2 {
    public var payments: PayPal.Path.V2.Payments { .init(contract: contract) }
}
