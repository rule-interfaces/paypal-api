public import Pay_Pal_Types

extension PayPal.Path.V1.Reporting {
    public struct Transactions: Sendable {
        package let contract: PayPalContracts.API
    }
}

extension PayPal.Path.V1.Reporting {
    public var transactions: PayPal.Path.V1.Reporting.Transactions { .init(contract: contract) }
}

extension PayPal.Path.V1.Reporting.Transactions {
    public func list(
        startDate: String,
        endDate: String,
        transactionId: String? = nil,
        transactionType: String? = nil,
        transactionStatus: String? = nil,
        transactionAmount: String? = nil,
        transactionCurrency: String? = nil,
        paymentInstrumentType: String? = nil,
        storeId: String? = nil,
        terminalId: String? = nil,
        fields: String? = nil,
        balanceAffectingRecordsOnly: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil
    ) async throws(PayPal.Failure) -> PayPal.SearchResponse {
        try await self.contract.v1.reporting.transactions.list(
            PayPalContracts.API.V1.Reporting.Transactions.Request.ListQuery(
                startDate: startDate,
                endDate: endDate,
                transactionId: transactionId,
                transactionType: transactionType,
                transactionStatus: transactionStatus,
                transactionAmount: transactionAmount,
                transactionCurrency: transactionCurrency,
                paymentInstrumentType: paymentInstrumentType,
                storeId: storeId,
                terminalId: terminalId,
                fields: fields,
                balanceAffectingRecordsOnly: balanceAffectingRecordsOnly,
                pageSize: pageSize,
                page: page
            )
        )
    }
}
