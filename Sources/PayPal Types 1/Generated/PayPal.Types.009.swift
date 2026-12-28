public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct P24Request: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var email: String
        public var countryCode: String
        public var experienceContext: PayPal.ExperienceContextBase?

        public init(name: String, email: String, countryCode: String, experienceContext: PayPal.ExperienceContextBase? = nil) {
            self.name = name
            self.email = email
            self.countryCode = countryCode
            self.experienceContext = experienceContext
        }
    }
}
