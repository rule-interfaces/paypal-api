public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPal.Path.V2.Invoicing {
    public struct Invoices: Sendable {
        package let contract: PayPalContracts.API
    }
}

extension PayPal.Path.V2.Invoicing {
    public var invoices: PayPal.Path.V2.Invoicing.Invoices { .init(contract: contract) }
}

extension PayPal.Path.V2.Invoicing.Invoices {
    public func list(page: Int64? = nil, pageSize: Int64? = nil, totalRequired: Bool? = nil, fields: String? = nil) async throws(PayPal.Failure) -> PayPal.Invoices {
        try await self.contract.v2.invoicing.invoices.list(PayPalContracts.API.V2.Invoicing.Invoices.Request.ListQuery(page: page, pageSize: pageSize, totalRequired: totalRequired, fields: fields))
    }

    public func create(
        detail: PayPal.InvoiceDetail,
        id: String? = nil,
        parentId: String? = nil,
        status: PayPalContracts.API.V2.Invoicing.Invoices.Request.Create.Status? = nil,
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
        try await self.contract.v2.invoicing.invoices.create(
            PayPalContracts.API.V2.Invoicing.Invoices.Request.Create(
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
}
