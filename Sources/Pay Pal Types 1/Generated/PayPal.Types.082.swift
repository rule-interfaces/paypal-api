public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoicingName: Hashable, Sendable, JSON.Coded {
        public var prefix: String?
        public var givenName: String?
        public var surname: String?
        public var middleName: String?
        public var suffix: String?
        public var alternateFullName: String?
        public var fullName: String?

        public init(
            prefix: String? = nil,
            givenName: String? = nil,
            surname: String? = nil,
            middleName: String? = nil,
            suffix: String? = nil,
            alternateFullName: String? = nil,
            fullName: String? = nil
        ) {
            self.prefix = prefix
            self.givenName = givenName
            self.surname = surname
            self.middleName = middleName
            self.suffix = suffix
            self.alternateFullName = alternateFullName
            self.fullName = fullName
        }
    }
}
