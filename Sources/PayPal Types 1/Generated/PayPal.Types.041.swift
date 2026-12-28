public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PhoneWithType: Hashable, Sendable, JSON.Coded {
        public var phoneNumber: PayPal.PhoneNumberWithoutCountryCode
        public var phoneType: PayPal.PhoneWithType.PhoneType?

        public init(phoneNumber: PayPal.PhoneNumberWithoutCountryCode, phoneType: PayPal.PhoneWithType.PhoneType? = nil) {
            self.phoneNumber = phoneNumber
            self.phoneType = phoneType
        }
    }
}

extension PayPal.PhoneWithType.PhoneType {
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

extension PayPal.PhoneWithType {
    public enum PhoneType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fax
        case home
        case mobile
        case other
        case pager
        case otherValue(String)
    }
}
