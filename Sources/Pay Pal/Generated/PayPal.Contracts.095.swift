public import Pay_Pal_Types

extension PayPal.Path.V3 {
    public struct Vault: Sendable {
        package let contract: PayPalContracts.API
    }
}

extension PayPal.Path.V3 {
    public var vault: PayPal.Path.V3.Vault { .init(contract: contract) }
}
