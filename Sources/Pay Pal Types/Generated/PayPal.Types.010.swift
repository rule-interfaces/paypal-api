public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrustlyRequest: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var countryCode: String
        public var email: String
        public var experienceContext: PayPal.ExperienceContextBase?

        public init(name: String, countryCode: String, email: String, experienceContext: PayPal.ExperienceContextBase? = nil) {
            self.name = name
            self.countryCode = countryCode
            self.email = email
            self.experienceContext = experienceContext
        }
    }
}
