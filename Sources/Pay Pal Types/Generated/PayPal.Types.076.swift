public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SupplementaryData: Hashable, Sendable, JSON.Coded {
        public var card: PayPal.CardSupplementaryData?
        public var risk: PayPal.RiskSupplementaryData?

        public init(card: PayPal.CardSupplementaryData? = nil, risk: PayPal.RiskSupplementaryData? = nil) {
            self.card = card
            self.risk = risk
        }
    }
}
