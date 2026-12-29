public import Pay_Pal_Types

extension PayPal.Path.V1 {
    public struct Customer: Sendable {
        package let contract: PayPalContracts.API
    }
}

extension PayPal.Path.V1 {
    public var customer: PayPal.Path.V1.Customer { .init(contract: contract) }
}
