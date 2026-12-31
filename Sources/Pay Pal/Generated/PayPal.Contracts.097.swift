public import HTTP
public import HTTP_Router_Reply
public import Pay_Pal_Types

extension PayPal.Path.V3.Vault {
    public struct SetupTokens: Sendable {
        package let contract: PayPalContracts.API
    }
}

extension PayPal.Path.V3.Vault {
    public var setupTokens: PayPal.Path.V3.Vault.SetupTokens { .init(contract: contract) }
}

extension PayPal.Path.V3.Vault.SetupTokens {
    public func create(
        paymentSource: PayPalContracts.API.V3.Vault.SetupTokens.Request.Create.PaymentSource,
        customer: PayPalContracts.API.V3.Vault.SetupTokens.Request.Create.Customer? = nil,
        payPalRequestId: String? = nil
    ) async throws(PayPal.Failure) -> PayPal.SetupTokenResponse {
        try await self.contract.v3.vault.setupTokens.create(
            PayPalContracts.API.V3.Vault.SetupTokens.Request.CreateHeaders(payPalRequestId: payPalRequestId),
            PayPalContracts.API.V3.Vault.SetupTokens.Request.Create(paymentSource: paymentSource, customer: customer)
        ).body
    }

    public func createReply(
        paymentSource: PayPalContracts.API.V3.Vault.SetupTokens.Request.Create.PaymentSource,
        customer: PayPalContracts.API.V3.Vault.SetupTokens.Request.Create.Customer? = nil,
        payPalRequestId: String? = nil
    ) async throws(PayPal.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, PayPal.SetupTokenResponse> {
        try await self.contract.v3.vault.setupTokens.create(
            PayPalContracts.API.V3.Vault.SetupTokens.Request.CreateHeaders(payPalRequestId: payPalRequestId),
            PayPalContracts.API.V3.Vault.SetupTokens.Request.Create(paymentSource: paymentSource, customer: customer)
        )
    }
}
