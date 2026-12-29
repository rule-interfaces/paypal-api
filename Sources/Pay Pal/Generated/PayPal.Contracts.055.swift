public import HTTP
public import HTTP_Router_Interface
public import Interface

extension PayPalContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PaymentExperience: PaymentExperience.Interface, Sendable {
        public protocol Interface {
            var webProfiles: PayPalContracts.API.V1.PaymentExperience.WebProfiles { get }
        }
    }
}

extension PayPalContracts.API.V1.PaymentExperience: HTTP.Interface {}
