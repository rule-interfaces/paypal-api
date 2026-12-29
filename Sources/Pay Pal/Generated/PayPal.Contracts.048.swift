public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Pay_Pal_Types

extension PayPalContracts.API.V1.Notifications {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct WebhooksLookup: WebhooksLookup.Interface, Sendable {
        public protocol Interface {
            func list() async throws(PayPal.Failure) -> PayPal.WebhookLookupList
            func create() async throws(PayPal.Failure) -> PayPal.WebhooksLookup
            func get(webhookLookupId: String) async throws(PayPal.Failure) -> PayPal.WebhooksLookup
            func delete(webhookLookupId: String) async throws(PayPal.Failure)
        }
    }
}

extension PayPalContracts.API.V1.Notifications.WebhooksLookup: HTTP.Interface {}

extension PayPalContracts.API.V1.Notifications.WebhooksLookup.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/notifications/webhooks-lookup"
    }
}

extension PayPalContracts.API.V1.Notifications.WebhooksLookup.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/notifications/webhooks-lookup"
    }
}

extension PayPalContracts.API.V1.Notifications.WebhooksLookup.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/notifications/webhooks-lookup"
        \.webhookLookupId
    }
}

extension PayPalContracts.API.V1.Notifications.WebhooksLookup.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/notifications/webhooks-lookup"
        \.webhookLookupId
    }
}
