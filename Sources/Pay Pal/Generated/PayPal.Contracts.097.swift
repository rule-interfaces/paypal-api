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
        _ headers: PayPalContracts.API.V3.Vault.SetupTokens.Request.CreateHeaders,
        _ request: PayPalContracts.API.V3.Vault.SetupTokens.Request.Create
    ) async throws(PayPal.Failure) -> PayPal.SetupTokenResponse {
        try await self.contract.v3.vault.setupTokens.create(headers, request).body
    }

    public func createReply(
        _ headers: PayPalContracts.API.V3.Vault.SetupTokens.Request.CreateHeaders,
        _ request: PayPalContracts.API.V3.Vault.SetupTokens.Request.Create
    ) async throws(PayPal.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, PayPal.SetupTokenResponse> {
        try await self.contract.v3.vault.setupTokens.create(headers, request)
    }
}
