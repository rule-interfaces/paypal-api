public import HTTP
public import HTTP_Router_Reply
public import Pay_Pal_Types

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
        _ headers: PayPalContracts.API.V3.Vault.PaymentTokens.Request.CreateHeaders,
        _ request: PayPalContracts.API.V3.Vault.PaymentTokens.Request.Create
    ) async throws(PayPal.Failure) -> PayPal.PaymentTokenResponse {
        try await self.contract.v3.vault.paymentTokens.create(headers, request).body
    }

    public func createReply(
        _ headers: PayPalContracts.API.V3.Vault.PaymentTokens.Request.CreateHeaders,
        _ request: PayPalContracts.API.V3.Vault.PaymentTokens.Request.Create
    ) async throws(PayPal.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, PayPal.PaymentTokenResponse> {
        try await self.contract.v3.vault.paymentTokens.create(headers, request)
    }
}
