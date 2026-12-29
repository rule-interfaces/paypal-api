public import Pay_Pal_Types

extension PayPal.Path.V2.Invoicing.AccountingSync.Invoice {
    public struct Connections: Sendable {
        package let contract: PayPalContracts.API
        package let id: String
    }
}

extension PayPal.Path.V2.Invoicing.AccountingSync.Invoice {
    public var connections: PayPal.Path.V2.Invoicing.AccountingSync.Invoice.Connections { .init(contract: contract, id: id) }
}

extension PayPal.Path.V2.Invoicing.AccountingSync.Invoice.Connections {
    public func list() async throws(PayPal.Failure) -> PayPal.InvoiceConnectionDetails { try await self.contract.v2.invoicing.accountingSync.invoices.connections.list(id: self.id) }
}
