public import Pay_Pal_Types

extension PayPal.Path.V3.Vault {
    public struct PaymentToken: Sendable {
        package let contract: PayPalContracts.API
        package let id: String
    }
}

extension PayPal.Path.V3.Vault {
    public func paymentToken(_ id: String) -> PayPal.Path.V3.Vault.PaymentToken { .init(contract: contract, id: id) }
}

extension PayPal.Path.V3.Vault.PaymentToken {
    public func get() async throws(PayPal.Failure) -> PayPal.PaymentTokenResponse { try await self.contract.v3.vault.paymentTokens.get(id: self.id) }

    public func delete() async throws(PayPal.Failure) { try await self.contract.v3.vault.paymentTokens.delete(id: self.id) }
}
