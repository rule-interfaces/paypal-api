public import PayPal_Types

extension PayPal.Path.V2.Invoicing {
    public struct AccountingSync: Sendable {
        package let contract: PayPalContracts.API
    }
}

extension PayPal.Path.V2.Invoicing {
    public var accountingSync: PayPal.Path.V2.Invoicing.AccountingSync { .init(contract: contract) }
}
