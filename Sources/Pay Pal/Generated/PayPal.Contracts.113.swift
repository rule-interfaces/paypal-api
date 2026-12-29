public import Pay_Pal_Types

extension PayPal.Path.V1 {
    public struct Payments: Sendable {
        package let contract: PayPalContracts.API
    }
}

extension PayPal.Path.V1 {
    public var payments: PayPal.Path.V1.Payments { .init(contract: contract) }
}
