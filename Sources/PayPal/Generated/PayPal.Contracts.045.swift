public import HTTP
public import HTTP_Router_Interface
public import Interface

extension PayPalContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Shipping: Shipping.Interface, Sendable {
        public protocol Interface {
            var trackersBatch: PayPalContracts.API.V1.Shipping.TrackersBatch { get }
            var trackers: PayPalContracts.API.V1.Shipping.Trackers { get }
        }
    }
}

extension PayPalContracts.API.V1.Shipping: HTTP.Interface {}
