public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BusinessPhoneDetail: Hashable, Sendable, JSON.Coded {
        public var countryCode: String
        public var nationalNumber: String
        public var type: PayPal.BusinessPhoneDetail.TypeValue
        public var extensionNumber: String?

        public init(countryCode: String, nationalNumber: String, type: PayPal.BusinessPhoneDetail.TypeValue, extensionNumber: String? = nil) {
            self.countryCode = countryCode
            self.nationalNumber = nationalNumber
            self.type = type
            self.extensionNumber = extensionNumber
        }
    }
}

extension PayPal.BusinessPhoneDetail.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CUSTOMER_SERVICE": .customerService
            case "BUSINESS": .business
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customerService: "CUSTOMER_SERVICE"
        case .business: "BUSINESS"
        case .other(let value): value
        }
    }
}

extension PayPal.BusinessPhoneDetail {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customerService
        case business
        case other(String)
    }
}
