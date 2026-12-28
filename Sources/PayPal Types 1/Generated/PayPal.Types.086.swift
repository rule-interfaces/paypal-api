public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PhoneDetail: Hashable, Sendable, JSON.Coded {
        public var countryCode: String
        public var nationalNumber: String
        public var phoneType: PayPal.PhoneDetail.PhoneType
        public var extensionNumber: String?

        public init(countryCode: String, nationalNumber: String, phoneType: PayPal.PhoneDetail.PhoneType, extensionNumber: String? = nil) {
            self.countryCode = countryCode
            self.nationalNumber = nationalNumber
            self.phoneType = phoneType
            self.extensionNumber = extensionNumber
        }
    }
}

extension PayPal.PhoneDetail.PhoneType {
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

extension PayPal.PhoneDetail {
    public enum PhoneType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fax
        case home
        case mobile
        case other
        case pager
        case otherValue(String)
    }
}
