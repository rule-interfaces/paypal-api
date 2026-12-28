public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingExperiencePreference: Hashable, Sendable, JSON.Coded {
        public var experienceId: String?
        public var billingContextSet: Bool?

        public init(experienceId: String? = nil, billingContextSet: Bool? = nil) {
            self.experienceId = experienceId
            self.billingContextSet = billingContextSet
        }
    }
}
