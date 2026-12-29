public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPalContracts.API.V1.Notifications.Webhooks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EventTypes: EventTypes.Interface, Sendable {
        public protocol Interface {
            func list(webhookId: String) async throws(PayPal.Failure) -> PayPal.EventTypeList
        }
    }
}

extension PayPalContracts.API.V1.Notifications.Webhooks.EventTypes: HTTP.Interface {}

extension PayPalContracts.API.V1.Notifications.Webhooks.EventTypes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/notifications/webhooks"
        \.webhookId
        "event-types"
    }
}
