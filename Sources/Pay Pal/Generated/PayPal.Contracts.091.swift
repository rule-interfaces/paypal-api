public import Pay_Pal_Types

extension PayPal.Path.V2 {
    public struct Customer: Sendable {
        package let contract: PayPalContracts.API
    }
}

extension PayPal.Path.V2 {
    public var customer: PayPal.Path.V2.Customer { .init(contract: contract) }
}
