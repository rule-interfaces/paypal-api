public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayoutAttributes: Hashable, Sendable, JSON.Coded {
        public var marketplace: Bool?
        public var kycRequired: Bool?
        public var countryTransferMethodCurrencySelection: [PayPal.CountryTransferMethodCurrencySelection]?

        public init(marketplace: Bool? = nil, kycRequired: Bool? = nil, countryTransferMethodCurrencySelection: [PayPal.CountryTransferMethodCurrencySelection]? = nil) {
            self.marketplace = marketplace
            self.kycRequired = kycRequired
            self.countryTransferMethodCurrencySelection = countryTransferMethodCurrencySelection
        }
    }
}
