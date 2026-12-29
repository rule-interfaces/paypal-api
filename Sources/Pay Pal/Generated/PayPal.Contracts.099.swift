public import Pay_Pal_Types

extension PayPal.Path.V3.Vault {
    public struct SetupToken: Sendable {
        package let contract: PayPalContracts.API
        package let id: String
    }
}

extension PayPal.Path.V3.Vault {
    public func setupToken(_ id: String) -> PayPal.Path.V3.Vault.SetupToken { .init(contract: contract, id: id) }
}

extension PayPal.Path.V3.Vault.SetupToken {
    public func get() async throws(PayPal.Failure) -> PayPal.SetupTokenResponse { try await self.contract.v3.vault.setupTokens.get(id: self.id) }
}
