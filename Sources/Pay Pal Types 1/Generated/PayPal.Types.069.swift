public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperienceContextBaseWithoutBrandShipping: Hashable, Sendable, JSON.Coded {
        public var returnUrl: String
        public var cancelUrl: String
        public var locale: String?

        public init(returnUrl: String, cancelUrl: String, locale: String? = nil) {
            self.returnUrl = returnUrl
            self.cancelUrl = cancelUrl
            self.locale = locale
        }
    }
}
