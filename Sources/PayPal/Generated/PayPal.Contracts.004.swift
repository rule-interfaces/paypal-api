public import HTTP
public import HTTP_Router_Interface
public import Interface

extension PayPalContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Checkout: Checkout.Interface, Sendable {
        public protocol Interface {
            var orders: PayPalContracts.API.V2.Checkout.Orders { get }
        }
    }
}

extension PayPalContracts.API.V2.Checkout: HTTP.Interface {}
