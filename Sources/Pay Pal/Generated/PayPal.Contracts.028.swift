public import HTTP
public import HTTP_Router_Interface
public import Interface

extension PayPalContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V3: V3.Interface, Sendable {
        public protocol Interface {
            var vault: PayPalContracts.API.V3.Vault { get }
        }
    }
}

extension PayPalContracts.API.V3: HTTP.Interface {}
