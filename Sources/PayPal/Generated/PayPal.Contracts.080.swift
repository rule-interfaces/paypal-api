public import PayPal_Types

extension PayPal.Path.V2.Invoicing.AccountingSync {
    public struct Merchant: Sendable {
        package let contract: PayPalContracts.API
    }
}

extension PayPal.Path.V2.Invoicing.AccountingSync {
    public var merchant: PayPal.Path.V2.Invoicing.AccountingSync.Merchant { .init(contract: contract) }
}
