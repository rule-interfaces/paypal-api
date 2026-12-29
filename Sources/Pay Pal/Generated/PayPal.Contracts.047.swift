public import Coder
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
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
    public struct Webhooks: Webhooks.Interface, Sendable {
        public protocol Interface {
            var eventTypes: PayPalContracts.API.V1.Notifications.Webhooks.EventTypes { get }
            func list(_ query: PayPalContracts.API.V1.Notifications.Webhooks.Request.ListQuery) async throws(PayPal.Failure) -> PayPal.WebhookList
            func create(_ request: PayPalContracts.API.V1.Notifications.Webhooks.Request.Create) async throws(PayPal.Failure) -> PayPal.Webhook
            func get(webhookId: String) async throws(PayPal.Failure) -> PayPal.Webhook
            func update(webhookId: String, _ request: [PayPal.Patch]) async throws(PayPal.Failure) -> PayPal.Webhook
            func delete(webhookId: String) async throws(PayPal.Failure)
        }
    }
}

extension PayPalContracts.API.V1.Notifications.Webhooks: HTTP.Interface {}

extension PayPalContracts.API.V1.Notifications.Webhooks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/notifications/webhooks"
        HTTP.Query.form(PayPalContracts.API.V1.Notifications.Webhooks.Request.ListQuery.self)
    }
}

extension PayPalContracts.API.V1.Notifications.Webhooks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/notifications/webhooks"
        HTTP.Body.json(PayPalContracts.API.V1.Notifications.Webhooks.Request.Create.self)
    }
}

extension PayPalContracts.API.V1.Notifications.Webhooks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/notifications/webhooks"
        \.webhookId
    }
}

extension PayPalContracts.API.V1.Notifications.Webhooks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/notifications/webhooks"
        \.webhookId
        HTTP.Body.json([PayPal.Patch].self)
    }
}

extension PayPalContracts.API.V1.Notifications.Webhooks.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/notifications/webhooks"
        \.webhookId
    }
}

extension PayPalContracts.API.V1.Notifications.Webhooks {
    public enum Request {}
}

extension PayPalContracts.API.V1.Notifications.Webhooks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var anchorType: PayPalContracts.API.V1.Notifications.Webhooks.Request.ListQuery.AnchorType?

        public init(anchorType: PayPalContracts.API.V1.Notifications.Webhooks.Request.ListQuery.AnchorType? = nil) {
            self.anchorType = anchorType
        }
    }
}

extension PayPalContracts.API.V1.Notifications.Webhooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var eventTypes: [PayPal.EventType]
        public var id: String?
        public var links: [PayPal.VaultLinkDescription]?

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, eventTypes: [PayPal.EventType], id: String? = nil, links: [PayPal.VaultLinkDescription]? = nil) {
            self.url = url
            self.eventTypes = eventTypes
            self.id = id
            self.links = links
        }
    }
}

extension PayPalContracts.API.V1.Notifications.Webhooks.Request.ListQuery.AnchorType {
    public var description: String { rawValue }
}

extension PayPalContracts.API.V1.Notifications.Webhooks.Request.ListQuery {
    public enum AnchorType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case application = "APPLICATION"
        case account = "ACCOUNT"
    }
}
