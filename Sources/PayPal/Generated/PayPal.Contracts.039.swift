public import HTTP
public import HTTP_Router_Interface
public import Interface

extension PayPalContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Payments: Payments.Interface, Sendable {
        public protocol Interface {
            var payouts: PayPalContracts.API.V1.Payments.Payouts { get }
            var payoutsItem: PayPalContracts.API.V1.Payments.PayoutsItem { get }
        }
    }
}

extension PayPalContracts.API.V1.Payments: HTTP.Interface {}
