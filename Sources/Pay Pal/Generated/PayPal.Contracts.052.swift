public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPalContracts.API.V1.Notifications {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SimulateEvent: SimulateEvent.Interface, Sendable {
        public protocol Interface {
            func simulate(_ request: PayPalContracts.API.V1.Notifications.SimulateEvent.Request.Simulate) async throws(PayPal.Failure) -> PayPal.Event
        }
    }
}

extension PayPalContracts.API.V1.Notifications.SimulateEvent: HTTP.Interface {}

extension PayPalContracts.API.V1.Notifications.SimulateEvent.Simulate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/notifications/simulate-event"
        HTTP.Body.json(PayPalContracts.API.V1.Notifications.SimulateEvent.Request.Simulate.self)
    }
}

extension PayPalContracts.API.V1.Notifications.SimulateEvent {
    public enum Request {}
}

extension PayPalContracts.API.V1.Notifications.SimulateEvent.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Simulate: Hashable, Sendable, JSON.Coded {
        public var eventType: String
        public var webhookId: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var resourceVersion: String?

        public init(eventType: String, webhookId: String? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, resourceVersion: String? = nil) {
            self.eventType = eventType
            self.webhookId = webhookId
            self.url = url
            self.resourceVersion = resourceVersion
        }
    }
}
