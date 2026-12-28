public import HTTP
public import HTTP_Router_Interface
public import Interface

extension PayPalContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v2: PayPalContracts.API.V2 { get }
            var v3: PayPalContracts.API.V3 { get }
            var v1: PayPalContracts.API.V1 { get }
        }
    }
}

extension PayPalContracts.API: HTTP.Interface {}
