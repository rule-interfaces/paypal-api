public import Pay_Pal_Types

extension PayPal.Path.V1 {
    public struct Notifications: Sendable {
        package let contract: PayPalContracts.API
    }
}

extension PayPal.Path.V1 {
    public var notifications: PayPal.Path.V1.Notifications { .init(contract: contract) }
}
