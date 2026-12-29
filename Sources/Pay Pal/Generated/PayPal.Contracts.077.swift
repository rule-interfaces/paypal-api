public import Pay_Pal_Types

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
        _ query: PayPalContracts.API.V2.Invoicing.SearchInvoices.Request.SearchQuery,
        _ request: PayPalContracts.API.V2.Invoicing.SearchInvoices.Request.Search
    ) async throws(PayPal.Failure) -> PayPal.Invoices {
        try await self.contract.v2.invoicing.searchInvoices.search(query, request)
    }
}
