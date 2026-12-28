public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdealRequest: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var countryCode: String
        public var bic: String?
        public var experienceContext: PayPal.ExperienceContextBase?

        public init(name: String, countryCode: String, bic: String? = nil, experienceContext: PayPal.ExperienceContextBase? = nil) {
            self.name = name
            self.countryCode = countryCode
            self.bic = bic
            self.experienceContext = experienceContext
        }
    }
}
