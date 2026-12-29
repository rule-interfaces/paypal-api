public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPalContracts.API.V1.Notifications {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct WebhooksEvents: WebhooksEvents.Interface, Sendable {
        public protocol Interface {
            func list(_ query: PayPalContracts.API.V1.Notifications.WebhooksEvents.Request.ListQuery) async throws(PayPal.Failure) -> PayPal.EventList
            func get(eventId: String) async throws(PayPal.Failure) -> PayPal.Event
            func resend(eventId: String, _ request: PayPalContracts.API.V1.Notifications.WebhooksEvents.Request.Resend) async throws(PayPal.Failure) -> PayPal.Event
        }
    }
}

extension PayPalContracts.API.V1.Notifications.WebhooksEvents: HTTP.Interface {}

extension PayPalContracts.API.V1.Notifications.WebhooksEvents.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/notifications/webhooks-events"
        HTTP.Query.form(PayPalContracts.API.V1.Notifications.WebhooksEvents.Request.ListQuery.self)
    }
}

extension PayPalContracts.API.V1.Notifications.WebhooksEvents.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/notifications/webhooks-events"
        \.eventId
    }
}

extension PayPalContracts.API.V1.Notifications.WebhooksEvents.Resend: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/notifications/webhooks-events"
        \.eventId
        "resend"
        HTTP.Body.json(PayPalContracts.API.V1.Notifications.WebhooksEvents.Request.Resend.self)
    }
}

extension PayPalContracts.API.V1.Notifications.WebhooksEvents {
    public enum Request {}
}

extension PayPalContracts.API.V1.Notifications.WebhooksEvents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var startTime: String?
        public var endTime: String?
        public var transactionId: String?
        public var eventType: String?

        public init(pageSize: Int64? = nil, startTime: String? = nil, endTime: String? = nil, transactionId: String? = nil, eventType: String? = nil) {
            self.pageSize = pageSize
            self.startTime = startTime
            self.endTime = endTime
            self.transactionId = transactionId
            self.eventType = eventType
        }
    }
}

extension PayPalContracts.API.V1.Notifications.WebhooksEvents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Resend: Hashable, Sendable, JSON.Coded {
        public var webhookIds: [String]?

        public init(webhookIds: [String]? = nil) {
            self.webhookIds = webhookIds
        }
    }
}
