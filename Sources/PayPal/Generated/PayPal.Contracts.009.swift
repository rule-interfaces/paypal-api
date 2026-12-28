public import HTTP
public import HTTP_Router_Interface
public import Interface

extension PayPalContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Payments: Payments.Interface, Sendable {
        public protocol Interface {
            var authorizations: PayPalContracts.API.V2.Payments.Authorizations { get }
            var captures: PayPalContracts.API.V2.Payments.Captures { get }
            var findEligibleMethods: PayPalContracts.API.V2.Payments.FindEligibleMethods { get }
            var refunds: PayPalContracts.API.V2.Payments.Refunds { get }
        }
    }
}

extension PayPalContracts.API.V2.Payments: HTTP.Interface {}
