public import HTTP
public import HTTP_Router_Interface
public import Interface

extension PayPalContracts.API.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Vault: Vault.Interface, Sendable {
        public protocol Interface {
            var paymentTokens: PayPalContracts.API.V3.Vault.PaymentTokens { get }
            var setupTokens: PayPalContracts.API.V3.Vault.SetupTokens { get }
        }
    }
}

extension PayPalContracts.API.V3.Vault: HTTP.Interface {}
