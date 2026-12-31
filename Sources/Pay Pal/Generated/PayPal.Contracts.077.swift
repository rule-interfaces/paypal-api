public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPal.Path.V2.Invoicing {
    public struct SearchInvoices: Sendable {
        package let contract: PayPalContracts.API
    }
}

extension PayPal.Path.V2.Invoicing {
    public var searchInvoices: PayPal.Path.V2.Invoicing.SearchInvoices { .init(contract: contract) }
}

extension PayPal.Path.V2.Invoicing.SearchInvoices {
    public func search(
        page: Int64? = nil,
        pageSize: Int64? = nil,
        totalRequired: Bool? = nil,
        recipientEmail: String? = nil,
        recipientFirstName: String? = nil,
        recipientLastName: String? = nil,
        recipientBusinessName: String? = nil,
        invoiceNumber: String? = nil,
        status: [PayPalContracts.API.V2.Invoicing.SearchInvoices.Request.Search.Status]? = nil,
        reference: String? = nil,
        currencyCode: String? = nil,
        memo: String? = nil,
        totalAmountRange: PayPal.AmountRange? = nil,
        invoiceDateRange: PayPal.DateRange? = nil,
        dueDateRange: PayPal.DateRange? = nil,
        paymentDateRange: PayPal.DateTimeRange? = nil,
        creationDateRange: PayPal.DateTimeRange? = nil,
        archived: Bool? = nil,
        fields: [String]? = nil
    ) async throws(PayPal.Failure) -> PayPal.Invoices {
        try await self.contract.v2.invoicing.searchInvoices.search(
            PayPalContracts.API.V2.Invoicing.SearchInvoices.Request.SearchQuery(page: page, pageSize: pageSize, totalRequired: totalRequired),
            PayPalContracts.API.V2.Invoicing.SearchInvoices.Request.Search(
                recipientEmail: recipientEmail,
                recipientFirstName: recipientFirstName,
                recipientLastName: recipientLastName,
                recipientBusinessName: recipientBusinessName,
                invoiceNumber: invoiceNumber,
                status: status,
                reference: reference,
                currencyCode: currencyCode,
                memo: memo,
                totalAmountRange: totalAmountRange,
                invoiceDateRange: invoiceDateRange,
                dueDateRange: dueDateRange,
                paymentDateRange: paymentDateRange,
                creationDateRange: creationDateRange,
                archived: archived,
                fields: fields
            )
        )
    }
}
