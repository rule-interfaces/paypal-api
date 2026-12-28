public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputFields: Hashable, Sendable, JSON.Coded {
        public var noShipping: Int64?
        public var addressOverride: Int64?

        public init(noShipping: Int64? = nil, addressOverride: Int64? = nil) {
            self.noShipping = noShipping
            self.addressOverride = addressOverride
        }
    }
}
