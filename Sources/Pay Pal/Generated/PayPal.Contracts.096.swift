public import HTTP
public import HTTP_Router_Reply
public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPal.Path.V3.Vault {
    public struct PaymentTokens: Sendable {
        package let contract: PayPalContracts.API
    }
}

extension PayPal.Path.V3.Vault {
    public var paymentTokens: PayPal.Path.V3.Vault.PaymentTokens { .init(contract: contract) }
}

extension PayPal.Path.V3.Vault.PaymentTokens {
    public func list(customerId: String, pageSize: Int64? = nil, page: Int64? = nil, totalRequired: Bool? = nil) async throws(PayPal.Failure) -> PayPal.CustomerVaultPaymentTokensResponse {
        try await self.contract.v3.vault.paymentTokens.list(
            PayPalContracts.API.V3.Vault.PaymentTokens.Request.ListQuery(customerId: customerId, pageSize: pageSize, page: page, totalRequired: totalRequired)
        )
    }

    public func create(
        paymentSource: PayPal.PaymentSourceRequest,
        customer: PayPalContracts.API.V3.Vault.PaymentTokens.Request.Create.Customer? = nil,
        payPalRequestId: String? = nil
    ) async throws(PayPal.Failure) -> PayPal.PaymentTokenResponse {
        try await self.contract.v3.vault.paymentTokens.create(
            PayPalContracts.API.V3.Vault.PaymentTokens.Request.CreateHeaders(payPalRequestId: payPalRequestId),
            PayPalContracts.API.V3.Vault.PaymentTokens.Request.Create(paymentSource: paymentSource, customer: customer)
        ).body
    }

    public func createReply(
        paymentSource: PayPal.PaymentSourceRequest,
        customer: PayPalContracts.API.V3.Vault.PaymentTokens.Request.Create.Customer? = nil,
        payPalRequestId: String? = nil
    ) async throws(PayPal.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, PayPal.PaymentTokenResponse> {
        try await self.contract.v3.vault.paymentTokens.create(
            PayPalContracts.API.V3.Vault.PaymentTokens.Request.CreateHeaders(payPalRequestId: payPalRequestId),
            PayPalContracts.API.V3.Vault.PaymentTokens.Request.Create(paymentSource: paymentSource, customer: customer)
        )
    }
}
