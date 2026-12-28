public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CryptoRequest: Hashable, Sendable, JSON.Coded {
        public var countryCode: String
        public var name: PayPal.CryptoAccountHolderName
        public var experienceContext: PayPal.ExperienceContextBaseWithoutBrandShipping

        public init(countryCode: String, name: PayPal.CryptoAccountHolderName, experienceContext: PayPal.ExperienceContextBaseWithoutBrandShipping) {
            self.countryCode = countryCode
            self.name = name
            self.experienceContext = experienceContext
        }
    }
}

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentsPlatformFee: Hashable, Sendable, JSON.Coded {
        public var amount: PayPal.Money
        public var payee: PayPal.PaymentsPayeeBase?

        public init(amount: PayPal.Money, payee: PayPal.PaymentsPayeeBase? = nil) {
            self.amount = amount
            self.payee = payee
        }
    }
}
