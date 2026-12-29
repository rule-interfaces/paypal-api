public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mandate: Hashable, Sendable, JSON.Coded {
        public var accepted: Bool

        public init(accepted: Bool) {
            self.accepted = accepted
        }
    }
}
