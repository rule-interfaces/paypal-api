public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersonPhoneDetail: Hashable, Sendable, JSON.Coded {
        public var countryCode: String
        public var nationalNumber: String
        public var type: PayPal.PersonPhoneDetail.TypeValue
        public var extensionNumber: String?

        public init(countryCode: String, nationalNumber: String, type: PayPal.PersonPhoneDetail.TypeValue, extensionNumber: String? = nil) {
            self.countryCode = countryCode
            self.nationalNumber = nationalNumber
            self.type = type
            self.extensionNumber = extensionNumber
        }
    }
}

extension PayPal.PersonPhoneDetail.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FAX": .fax
            case "HOME": .home
            case "MOBILE": .mobile
            case "OTHER": .other
            case "PAGER": .pager
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fax: "FAX"
        case .home: "HOME"
        case .mobile: "MOBILE"
        case .other: "OTHER"
        case .pager: "PAGER"
        case .otherValue(let value): value
        }
    }
}

extension PayPal.PersonPhoneDetail {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fax
        case home
        case mobile
        case other
        case pager
        case otherValue(String)
    }
}
