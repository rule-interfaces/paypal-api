public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PhoneNumberWithoutCountryCode: Hashable, Sendable, JSON.Coded {
        public var nationalNumber: String

        public init(nationalNumber: String) {
            self.nationalNumber = nationalNumber
        }
    }
}

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplePayExperienceContext: Hashable, Sendable, JSON.Coded {
        public var returnUrl: String
        public var cancelUrl: String

        public init(returnUrl: String, cancelUrl: String) {
            self.returnUrl = returnUrl
            self.cancelUrl = cancelUrl
        }
    }
}
