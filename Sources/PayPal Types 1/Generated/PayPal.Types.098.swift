public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BusinessNameDetail: Hashable, Sendable, JSON.Coded {
        public var type: PayPal.BusinessNameDetail.TypeValue
        public var businessName: String?

        public init(type: PayPal.BusinessNameDetail.TypeValue, businessName: String? = nil) {
            self.type = type
            self.businessName = businessName
        }
    }
}

extension PayPal.BusinessNameDetail.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DOING_BUSINESS_AS": .doingBusinessAs
            case "LEGAL_NAME": .legalName
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .doingBusinessAs: "DOING_BUSINESS_AS"
        case .legalName: "LEGAL_NAME"
        case .other(let value): value
        }
    }
}

extension PayPal.BusinessNameDetail {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case doingBusinessAs
        case legalName
        case other(String)
    }
}
