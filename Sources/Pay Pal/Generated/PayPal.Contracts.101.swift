public import Pay_Pal_Types

extension PayPal.Path.V1 {
    public struct Billing: Sendable {
        package let contract: PayPalContracts.API
    }
}

extension PayPal.Path.V1 {
    public var billing: PayPal.Path.V1.Billing { .init(contract: contract) }
}
