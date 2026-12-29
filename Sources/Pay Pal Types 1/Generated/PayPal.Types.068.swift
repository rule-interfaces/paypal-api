public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CryptoAccountHolderName: Hashable, Sendable, JSON.Coded {
        public var givenName: String
        public var surname: String
        public var prefix: String?
        public var middleName: String?

        public init(givenName: String, surname: String, prefix: String? = nil, middleName: String? = nil) {
            self.givenName = givenName
            self.surname = surname
            self.prefix = prefix
            self.middleName = middleName
        }
    }
}
