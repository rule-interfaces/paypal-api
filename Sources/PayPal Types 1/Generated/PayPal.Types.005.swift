import Coder_Macros
public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlikRequest: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var countryCode: String
        public var email: String?
        public var experienceContext: PayPal.BlikExperienceContext?
        @Named("level_0")
        public var level0: PayPal.BlikSeamless?
        public var oneClick: PayPal.BlikOneClick?

        public init(
            name: String,
            countryCode: String,
            email: String? = nil,
            experienceContext: PayPal.BlikExperienceContext? = nil,
            level0: PayPal.BlikSeamless? = nil,
            oneClick: PayPal.BlikOneClick? = nil
        ) {
            self.name = name
            self.countryCode = countryCode
            self.email = email
            self.experienceContext = experienceContext
            self.level0 = level0
            self.oneClick = oneClick
        }
    }
}
