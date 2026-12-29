public import Pay_Pal_Types

extension PayPal.Path.V2.Invoicing.Invoice {
    public struct Payment: Sendable {
        package let contract: PayPalContracts.API
        package let invoiceId: String
        package let transactionId: String
    }
}

extension PayPal.Path.V2.Invoicing.Invoice {
    public func payment(_ transactionId: String) -> PayPal.Path.V2.Invoicing.Invoice.Payment { .init(contract: contract, invoiceId: invoiceId, transactionId: transactionId) }
}

extension PayPal.Path.V2.Invoicing.Invoice.Payment {
    public func delete() async throws(PayPal.Failure) { try await self.contract.v2.invoicing.invoices.payments.delete(invoiceId: self.invoiceId, transactionId: self.transactionId) }
}
