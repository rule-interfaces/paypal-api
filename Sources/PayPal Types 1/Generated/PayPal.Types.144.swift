public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RiskSupplementaryData: Hashable, Sendable, JSON.Coded {
        public var customer: PayPal.ParticipantMetadata?

        public init(customer: PayPal.ParticipantMetadata? = nil) {
            self.customer = customer
        }
    }
}
