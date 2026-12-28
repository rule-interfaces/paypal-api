public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EpsRequest: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var countryCode: String
        public var experienceContext: PayPal.ExperienceContextBase?

        public init(name: String, countryCode: String, experienceContext: PayPal.ExperienceContextBase? = nil) {
            self.name = name
            self.countryCode = countryCode
            self.experienceContext = experienceContext
        }
    }
}

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GiropayRequest: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var countryCode: String
        public var experienceContext: PayPal.ExperienceContextBase?

        public init(name: String, countryCode: String, experienceContext: PayPal.ExperienceContextBase? = nil) {
            self.name = name
            self.countryCode = countryCode
            self.experienceContext = experienceContext
        }
    }
}
