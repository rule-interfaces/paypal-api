public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PhoneWithNationalRequiredAndCountryCode: Hashable, Sendable, JSON.Coded {
        public var nationalNumber: String
        public var countryCode: String?

        public init(nationalNumber: String, countryCode: String? = nil) {
            self.nationalNumber = nationalNumber
            self.countryCode = countryCode
        }
    }
}
