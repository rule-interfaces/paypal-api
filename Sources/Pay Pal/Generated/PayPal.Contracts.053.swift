public import HTTP
public import HTTP_Router_Interface
public import Interface

extension PayPalContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Notifications: Notifications.Interface, Sendable {
        public protocol Interface {
            var webhooks: PayPalContracts.API.V1.Notifications.Webhooks { get }
            var webhooksLookup: PayPalContracts.API.V1.Notifications.WebhooksLookup { get }
            var verifyWebhookSignature: PayPalContracts.API.V1.Notifications.VerifyWebhookSignature { get }
            var webhooksEventTypes: PayPalContracts.API.V1.Notifications.WebhooksEventTypes { get }
            var webhooksEvents: PayPalContracts.API.V1.Notifications.WebhooksEvents { get }
            var simulateEvent: PayPalContracts.API.V1.Notifications.SimulateEvent { get }
        }
    }
}

extension PayPalContracts.API.V1.Notifications: HTTP.Interface {}
