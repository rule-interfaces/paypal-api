public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultPhoneWithType: Hashable, Sendable, JSON.Coded {
        public var phoneNumber: PayPal.VaultPhoneWithType.PhoneNumber
        public var phoneType: PayPal.VaultPhoneWithType.PhoneType?

        public init(phoneNumber: PayPal.VaultPhoneWithType.PhoneNumber, phoneType: PayPal.VaultPhoneWithType.PhoneType? = nil) {
            self.phoneNumber = phoneNumber
            self.phoneType = phoneType
        }
    }
}

extension PayPal.VaultPhoneWithType.PhoneType {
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

extension PayPal.VaultPhoneWithType {
    public enum PhoneType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fax
        case home
        case mobile
        case other
        case pager
        case otherValue(String)
    }
}

extension PayPal.VaultPhoneWithType {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PhoneNumber: Hashable, Sendable, JSON.Coded {
        public var nationalNumber: String

        public init(nationalNumber: String) {
            self.nationalNumber = nationalNumber
        }
    }
}
