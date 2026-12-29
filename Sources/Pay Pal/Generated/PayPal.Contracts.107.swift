public import Pay_Pal_Types

extension PayPal.Path.V1 {
    public struct Catalogs: Sendable {
        package let contract: PayPalContracts.API
    }
}

extension PayPal.Path.V1 {
    public var catalogs: PayPal.Path.V1.Catalogs { .init(contract: contract) }
}
