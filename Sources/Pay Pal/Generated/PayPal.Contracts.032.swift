public import HTTP
public import HTTP_Router_Interface
public import Interface

extension PayPalContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Billing: Billing.Interface, Sendable {
        public protocol Interface {
            var plans: PayPalContracts.API.V1.Billing.Plans { get }
            var subscriptions: PayPalContracts.API.V1.Billing.Subscriptions { get }
        }
    }
}

extension PayPalContracts.API.V1.Billing: HTTP.Interface {}
