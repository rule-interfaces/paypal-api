public import Pay_Pal_Types

extension PayPal.Path.V2.Invoicing.Invoice {
    public struct Refund: Sendable {
        package let contract: PayPalContracts.API
        package let invoiceId: String
        package let transactionId: String
    }
}

extension PayPal.Path.V2.Invoicing.Invoice {
    public func refund(_ transactionId: String) -> PayPal.Path.V2.Invoicing.Invoice.Refund { .init(contract: contract, invoiceId: invoiceId, transactionId: transactionId) }
}

extension PayPal.Path.V2.Invoicing.Invoice.Refund {
    public func delete() async throws(PayPal.Failure) { try await self.contract.v2.invoicing.invoices.refunds.delete(invoiceId: self.invoiceId, transactionId: self.transactionId) }
}
