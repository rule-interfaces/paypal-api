public import HTTP
public import HTTP_Router_Interface
public import Interface

extension PayPalContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Customer: Customer.Interface, Sendable {
        public protocol Interface {
            var disputes: PayPalContracts.API.V1.Customer.Disputes { get }
        }
    }
}

extension PayPalContracts.API.V1.Customer: HTTP.Interface {}
