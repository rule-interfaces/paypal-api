public import Pay_Pal_Types

extension PayPal.Path.V2 {
    public struct Checkout: Sendable {
        package let contract: PayPalContracts.API
    }
}

extension PayPal.Path.V2 {
    public var checkout: PayPal.Path.V2.Checkout { .init(contract: contract) }
}
