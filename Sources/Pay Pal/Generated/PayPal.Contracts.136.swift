public import Pay_Pal_Types

extension PayPal.Path.V1 {
    public struct PaymentExperience: Sendable {
        package let contract: PayPalContracts.API
    }
}

extension PayPal.Path.V1 {
    public var paymentExperience: PayPal.Path.V1.PaymentExperience { .init(contract: contract) }
}
