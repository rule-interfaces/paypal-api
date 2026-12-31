public import Byte
public import HTTP
public import HTTP_Router_Reply
public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPal.Path.V2.Invoicing {
    public struct Invoice: Sendable {
        package let contract: PayPalContracts.API
        package let invoiceId: String
    }
}

extension PayPal.Path.V2.Invoicing {
    public func invoice(_ invoiceId: String) -> PayPal.Path.V2.Invoicing.Invoice { .init(contract: contract, invoiceId: invoiceId) }
}

extension PayPal.Path.V2.Invoicing.Invoice {
    public func send(
        subject: String? = nil,
        note: String? = nil,
        sendToInvoicer: Bool? = nil,
        sendToRecipient: Bool? = nil,
        additionalRecipients: [String]? = nil
    ) async throws(PayPal.Failure) -> PayPal.VaultLinkDescription {
        try await self.contract.v2.invoicing.invoices.send(
            invoiceId: self.invoiceId,
            PayPalContracts.API.V2.Invoicing.Invoices.Request.Send(
                subject: subject,
                note: note,
                sendToInvoicer: sendToInvoicer,
                sendToRecipient: sendToRecipient,
                additionalRecipients: additionalRecipients
            )
        ).body
    }

    public func remind(subject: String? = nil, note: String? = nil, sendToInvoicer: Bool? = nil, sendToRecipient: Bool? = nil, additionalRecipients: [String]? = nil) async throws(PayPal.Failure) {
        try await self.contract.v2.invoicing.invoices.remind(
            invoiceId: self.invoiceId,
            PayPalContracts.API.V2.Invoicing.Invoices.Request.Remind(
                subject: subject,
                note: note,
                sendToInvoicer: sendToInvoicer,
                sendToRecipient: sendToRecipient,
                additionalRecipients: additionalRecipients
            )
        )
    }

    public func cancel(subject: String? = nil, note: String? = nil, sendToInvoicer: Bool? = nil, sendToRecipient: Bool? = nil, additionalRecipients: [String]? = nil) async throws(PayPal.Failure) {
        try await self.contract.v2.invoicing.invoices.cancel(
            invoiceId: self.invoiceId,
            PayPalContracts.API.V2.Invoicing.Invoices.Request.Cancel(
                subject: subject,
                note: note,
                sendToInvoicer: sendToInvoicer,
                sendToRecipient: sendToRecipient,
                additionalRecipients: additionalRecipients
            )
        )
    }

    public func generateQrCode(width: Int64? = nil, height: Int64? = nil, action: String? = nil) async throws(PayPal.Failure) -> [Byte] {
        try await self.contract.v2.invoicing.invoices.generateQrCode(
            invoiceId: self.invoiceId,
            PayPalContracts.API.V2.Invoicing.Invoices.Request.GenerateQrCode(width: width, height: height, action: action)
        )
    }

    public func get() async throws(PayPal.Failure) -> PayPal.Invoice { try await self.contract.v2.invoicing.invoices.get(invoiceId: self.invoiceId) }

    public func replace(
        detail: PayPal.InvoiceDetail,
        sendToRecipient: Bool? = nil,
        sendToInvoicer: Bool? = nil,
        id: String? = nil,
        parentId: String? = nil,
        status: PayPalContracts.API.V2.Invoicing.Invoices.Request.Replace.Status? = nil,
        invoicer: PayPal.InvoicerInfo? = nil,
        primaryRecipients: [PayPal.RecipientInfo]? = nil,
        additionalRecipients: [String]? = nil,
        items: [PayPal.InvoicingItem]? = nil,
        configuration: PayPal.Configuration? = nil,
        amount: PayPal.AmountSummaryDetail? = nil,
        dueAmount: PayPal.Money? = nil,
        gratuity: PayPal.Money? = nil,
        payments: PayPal.Payments? = nil,
        refunds: PayPal.Refunds? = nil,
        links: [PayPal.VaultLinkDescription]? = nil
    ) async throws(PayPal.Failure) -> PayPal.Invoice {
        try await self.contract.v2.invoicing.invoices.replace(
            invoiceId: self.invoiceId,
            PayPalContracts.API.V2.Invoicing.Invoices.Request.ReplaceQuery(sendToRecipient: sendToRecipient, sendToInvoicer: sendToInvoicer),
            PayPalContracts.API.V2.Invoicing.Invoices.Request.Replace(
                detail: detail,
                id: id,
                parentId: parentId,
                status: status,
                invoicer: invoicer,
                primaryRecipients: primaryRecipients,
                additionalRecipients: additionalRecipients,
                items: items,
                configuration: configuration,
                amount: amount,
                dueAmount: dueAmount,
                gratuity: gratuity,
                payments: payments,
                refunds: refunds,
                links: links
            )
        )
    }

    public func delete() async throws(PayPal.Failure) { try await self.contract.v2.invoicing.invoices.delete(invoiceId: self.invoiceId) }

    public func sendReply(
        subject: String? = nil,
        note: String? = nil,
        sendToInvoicer: Bool? = nil,
        sendToRecipient: Bool? = nil,
        additionalRecipients: [String]? = nil
    ) async throws(PayPal.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, PayPal.VaultLinkDescription> {
        try await self.contract.v2.invoicing.invoices.send(
            invoiceId: self.invoiceId,
            PayPalContracts.API.V2.Invoicing.Invoices.Request.Send(
                subject: subject,
                note: note,
                sendToInvoicer: sendToInvoicer,
                sendToRecipient: sendToRecipient,
                additionalRecipients: additionalRecipients
            )
        )
    }
}
