public import HTTP
public import HTTP_Router_Interface
public import Interface

extension PayPalContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var billing: PayPalContracts.API.V1.Billing { get }
            var catalogs: PayPalContracts.API.V1.Catalogs { get }
            var customer: PayPalContracts.API.V1.Customer { get }
            var payments: PayPalContracts.API.V1.Payments { get }
            var reporting: PayPalContracts.API.V1.Reporting { get }
            var shipping: PayPalContracts.API.V1.Shipping { get }
            var notifications: PayPalContracts.API.V1.Notifications { get }
            var paymentExperience: PayPalContracts.API.V1.PaymentExperience { get }
        }
    }
}

extension PayPalContracts.API.V1: HTTP.Interface {}
