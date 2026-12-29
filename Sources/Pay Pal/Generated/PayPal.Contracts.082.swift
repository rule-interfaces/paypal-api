public import Pay_Pal_Types

extension PayPal.Path.V2.Invoicing.AccountingSync {
    public struct Invoices: Sendable {
        package let contract: PayPalContracts.API
    }
}

extension PayPal.Path.V2.Invoicing.AccountingSync {
    public var invoices: PayPal.Path.V2.Invoicing.AccountingSync.Invoices { .init(contract: contract) }
}
