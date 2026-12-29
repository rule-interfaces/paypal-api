public import Pay_Pal_Types

extension PayPal.Path.V1.Payments {
    public struct PayoutsItem: Sendable {
        package let contract: PayPalContracts.API
    }
}

extension PayPal.Path.V1.Payments {
    public var payoutsItem: PayPal.Path.V1.Payments.PayoutsItem { .init(contract: contract) }
}
