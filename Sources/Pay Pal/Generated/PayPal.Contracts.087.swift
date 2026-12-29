public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPal.Path.V2.Invoicing.Invoice {
    public struct Refunds: Sendable {
        package let contract: PayPalContracts.API
        package let invoiceId: String
    }
}

extension PayPal.Path.V2.Invoicing.Invoice {
    public var refunds: PayPal.Path.V2.Invoicing.Invoice.Refunds { .init(contract: contract, invoiceId: invoiceId) }
}

extension PayPal.Path.V2.Invoicing.Invoice.Refunds {
    public func create(
        method: PayPalContracts.API.V2.Invoicing.Invoices.Refunds.Request.Create.Method,
        type: PayPalContracts.API.V2.Invoicing.Invoices.Refunds.Request.Create.TypeValue? = nil,
        refundId: String? = nil,
        refundDate: String? = nil,
        amount: PayPal.Money? = nil
    ) async throws(PayPal.Failure) -> PayPal.RefundReference {
        try await self.contract.v2.invoicing.invoices.refunds.create(
            invoiceId: self.invoiceId,
            PayPalContracts.API.V2.Invoicing.Invoices.Refunds.Request.Create(method: method, type: type, refundId: refundId, refundDate: refundDate, amount: amount)
        )
    }
}
