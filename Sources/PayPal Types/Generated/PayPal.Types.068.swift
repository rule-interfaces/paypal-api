public import JSON
public import JSON_Macros
public import PayPal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookLookupList: Hashable, Sendable, JSON.Coded {
        public var webhooksLookups: [PayPal.WebhooksLookup]?

        public init(webhooksLookups: [PayPal.WebhooksLookup]? = nil) {
            self.webhooksLookups = webhooksLookups
        }
    }
}
