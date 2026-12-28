public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CountryTransferMethodCurrencySelection: Hashable, Sendable, JSON.Coded {
        public var country: String?
        public var transferMethods: [PayPal.TransferMethod]?

        public init(country: String? = nil, transferMethods: [PayPal.TransferMethod]? = nil) {
            self.country = country
            self.transferMethods = transferMethods
        }
    }
}
