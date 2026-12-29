public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPalContracts.API.V1.Notifications {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct WebhooksEventTypes: WebhooksEventTypes.Interface, Sendable {
        public protocol Interface {
            func list() async throws(PayPal.Failure) -> PayPal.EventTypeList
        }
    }
}

extension PayPalContracts.API.V1.Notifications.WebhooksEventTypes: HTTP.Interface {}

extension PayPalContracts.API.V1.Notifications.WebhooksEventTypes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/notifications/webhooks-event-types"
    }
}
