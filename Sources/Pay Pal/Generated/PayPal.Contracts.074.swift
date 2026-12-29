public import Pay_Pal_Types

extension PayPal.Path.V2 {
    public struct Invoicing: Sendable {
        package let contract: PayPalContracts.API
    }
}

extension PayPal.Path.V2 {
    public var invoicing: PayPal.Path.V2.Invoicing { .init(contract: contract) }
}
