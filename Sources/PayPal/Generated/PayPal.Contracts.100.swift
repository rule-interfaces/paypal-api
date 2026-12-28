public import PayPal_Types

extension PayPal.Path {
    public struct V1: Sendable {
        package let contract: PayPalContracts.API
    }
}

extension PayPal.Path {
    public var v1: PayPal.Path.V1 { .init(contract: contract) }
}
