public import Pay_Pal_Types

extension PayPal.Path.V2.Payments {
    public struct Authorizations: Sendable {
        package let contract: PayPalContracts.API
    }
}

extension PayPal.Path.V2.Payments {
    public var authorizations: PayPal.Path.V2.Payments.Authorizations { .init(contract: contract) }
}
