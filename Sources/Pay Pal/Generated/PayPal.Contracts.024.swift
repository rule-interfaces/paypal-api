public import HTTP
public import HTTP_Router_Interface
public import Interface

extension PayPalContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            var checkout: PayPalContracts.API.V2.Checkout { get }
            var payments: PayPalContracts.API.V2.Payments { get }
            var invoicing: PayPalContracts.API.V2.Invoicing { get }
            var customer: PayPalContracts.API.V2.Customer { get }
        }
    }
}

extension PayPalContracts.API.V2: HTTP.Interface {}
