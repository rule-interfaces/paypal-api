public import Pay_Pal_Types

extension PayPal.Path {
    public struct V2: Sendable {
        package let contract: PayPalContracts.API
    }
}

extension PayPal.Path {
    public var v2: PayPal.Path.V2 { .init(contract: contract) }
}
