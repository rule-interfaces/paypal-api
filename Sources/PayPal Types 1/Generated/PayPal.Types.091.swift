public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersonName: Hashable, Sendable, JSON.Coded {
        public let type: PayPal.PersonName.TypeValue
        public var prefix: String?
        public var givenName: String?
        public var surname: String?
        public var middleName: String?
        public var suffix: String?
        public var fullName: String?

        public init(prefix: String? = nil, givenName: String? = nil, surname: String? = nil, middleName: String? = nil, suffix: String? = nil, fullName: String? = nil) {
            self.prefix = prefix
            self.givenName = givenName
            self.surname = surname
            self.middleName = middleName
            self.suffix = suffix
            self.fullName = fullName
            self.type = .legal
        }

        private init(type: PayPal.PersonName.TypeValue, prefix: String?, givenName: String?, surname: String?, middleName: String?, suffix: String?, fullName: String?) {
            self.type = type
            self.prefix = prefix
            self.givenName = givenName
            self.surname = surname
            self.middleName = middleName
            self.suffix = suffix
            self.fullName = fullName
        }
    }
}

extension PayPal.PersonName.TypeValue {
    public var description: String { rawValue }
}

extension PayPal.PersonName {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case legal = "LEGAL"
    }
}
