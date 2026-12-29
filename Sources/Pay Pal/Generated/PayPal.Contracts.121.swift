public import Pay_Pal_Types

extension PayPal.Path.V1 {
    public struct Shipping: Sendable {
        package let contract: PayPalContracts.API
    }
}

extension PayPal.Path.V1 {
    public var shipping: PayPal.Path.V1.Shipping { .init(contract: contract) }
}
