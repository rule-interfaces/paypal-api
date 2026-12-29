public import Pay_Pal_Types

extension PayPal.Path.V1.Customer {
    public struct Disputes: Sendable {
        package let contract: PayPalContracts.API
    }
}

extension PayPal.Path.V1.Customer {
    public var disputes: PayPal.Path.V1.Customer.Disputes { .init(contract: contract) }
}

extension PayPal.Path.V1.Customer.Disputes {
    public func list(
        startTime: String? = nil,
        disputedTransactionId: String? = nil,
        pageSize: Int64? = nil,
        nextPageToken: String? = nil,
        disputeState: String? = nil,
        updateTimeBefore: String? = nil,
        updateTimeAfter: String? = nil
    ) async throws(PayPal.Failure) -> PayPal.DisputeSearch {
        try await self.contract.v1.customer.disputes.list(
            PayPalContracts.API.V1.Customer.Disputes.Request.ListQuery(
                startTime: startTime,
                disputedTransactionId: disputedTransactionId,
                pageSize: pageSize,
                nextPageToken: nextPageToken,
                disputeState: disputeState,
                updateTimeBefore: updateTimeBefore,
                updateTimeAfter: updateTimeAfter
            )
        )
    }
}
