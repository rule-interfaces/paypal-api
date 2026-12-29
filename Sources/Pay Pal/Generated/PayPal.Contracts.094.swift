public import Pay_Pal_Types

extension PayPal.Path {
    public struct V3: Sendable {
        package let contract: PayPalContracts.API
    }
}

extension PayPal.Path {
    public var v3: PayPal.Path.V3 { .init(contract: contract) }
}
