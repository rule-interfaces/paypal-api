public import PayPal_Types

extension PayPal.Path.V1 {
    public struct Reporting: Sendable {
        package let contract: PayPalContracts.API
    }
}

extension PayPal.Path.V1 {
    public var reporting: PayPal.Path.V1.Reporting { .init(contract: contract) }
}
