public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPalContracts.API.V1.Shipping {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TrackersBatch: TrackersBatch.Interface, Sendable {
        public protocol Interface {
            func create(_ request: PayPalContracts.API.V1.Shipping.TrackersBatch.Request.Create) async throws(PayPal.Failure) -> PayPal.BatchTrackerCollection
        }
    }
}

extension PayPalContracts.API.V1.Shipping.TrackersBatch: HTTP.Interface {}

extension PayPalContracts.API.V1.Shipping.TrackersBatch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/shipping/trackers-batch"
        HTTP.Body.json(PayPalContracts.API.V1.Shipping.TrackersBatch.Request.Create.self)
    }
}

extension PayPalContracts.API.V1.Shipping.TrackersBatch {
    public enum Request {}
}

extension PayPalContracts.API.V1.Shipping.TrackersBatch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var trackers: [PayPal.TrackingTracker]?
        public var links: [PayPal.VaultLinkDescription]?

        public init(trackers: [PayPal.TrackingTracker]? = nil, links: [PayPal.VaultLinkDescription]? = nil) {
            self.trackers = trackers
            self.links = links
        }
    }
}
