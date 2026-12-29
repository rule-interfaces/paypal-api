public import Pay_Pal_Types

extension PayPal.Path.V2.Invoicing.AccountingSync {
    public struct Invoice: Sendable {
        package let contract: PayPalContracts.API
        package let id: String
    }
}

extension PayPal.Path.V2.Invoicing.AccountingSync {
    public func invoice(_ id: String) -> PayPal.Path.V2.Invoicing.AccountingSync.Invoice { .init(contract: contract, id: id) }
}
