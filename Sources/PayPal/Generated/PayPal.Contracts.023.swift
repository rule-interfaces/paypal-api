public import HTTP
public import HTTP_Router_Interface
public import Interface

extension PayPalContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Customer: Customer.Interface, Sendable {
        public protocol Interface {
            var partnerReferrals: PayPalContracts.API.V2.Customer.PartnerReferrals { get }
        }
    }
}

extension PayPalContracts.API.V2.Customer: HTTP.Interface {}
