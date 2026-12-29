public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookList: Hashable, Sendable, JSON.Coded {
        public var webhooks: [PayPal.Webhook]?

        public init(webhooks: [PayPal.Webhook]? = nil) {
            self.webhooks = webhooks
        }
    }
}
