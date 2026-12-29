public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPal.Path.V2.Invoicing.Invoice {
    public struct Payments: Sendable {
        package let contract: PayPalContracts.API
        package let invoiceId: String
    }
}

extension PayPal.Path.V2.Invoicing.Invoice {
    public var payments: PayPal.Path.V2.Invoicing.Invoice.Payments { .init(contract: contract, invoiceId: invoiceId) }
}

extension PayPal.Path.V2.Invoicing.Invoice.Payments {
    public func create(
        method: PayPalContracts.API.V2.Invoicing.Invoices.Payments.Request.Create.Method,
        type: PayPalContracts.API.V2.Invoicing.Invoices.Payments.Request.Create.TypeValue? = nil,
        paymentId: String? = nil,
        paymentDate: String? = nil,
        note: String? = nil,
        amount: PayPal.Money? = nil,
        shippingInfo: PayPal.ContactNameAddress? = nil
    ) async throws(PayPal.Failure) -> PayPal.PaymentReference {
        try await self.contract.v2.invoicing.invoices.payments.create(
            invoiceId: self.invoiceId,
            PayPalContracts.API.V2.Invoicing.Invoices.Payments.Request.Create(
                method: method,
                type: type,
                paymentId: paymentId,
                paymentDate: paymentDate,
                note: note,
                amount: amount,
                shippingInfo: shippingInfo
            )
        )
    }
}
