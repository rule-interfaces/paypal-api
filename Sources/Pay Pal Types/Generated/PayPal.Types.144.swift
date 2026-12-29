public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionPaymentSourceResponse: Hashable, Sendable, JSON.Coded {
        public var card: PayPal.CardResponseWithBillingAddress?

        public init(card: PayPal.CardResponseWithBillingAddress? = nil) {
            self.card = card
        }
    }
}
