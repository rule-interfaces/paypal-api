public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemplateDisplayPreference: Hashable, Sendable, JSON.Coded {
        public var hidden: Bool?

        public init(hidden: Bool? = nil) {
            self.hidden = hidden
        }
    }
}
