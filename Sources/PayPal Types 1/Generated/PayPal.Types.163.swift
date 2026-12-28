public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodCommon: Hashable, Sendable, JSON.Coded {
        public var canBeVaulted: Bool?
        public var countryCode: String?
        public var productCode: PayPal.PaymentMethodCommon.ProductCode?

        public init(canBeVaulted: Bool? = nil, countryCode: String? = nil, productCode: PayPal.PaymentMethodCommon.ProductCode? = nil) {
            self.canBeVaulted = canBeVaulted
            self.countryCode = countryCode
            self.productCode = productCode
        }
    }
}

extension PayPal.PaymentMethodCommon.ProductCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CREDIT": .credit
            case "PAYLATER": .paylater
            case "PAY_IN_3": .payIn3
            case "PAY_IN_4": .payIn4
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .credit: "CREDIT"
        case .paylater: "PAYLATER"
        case .payIn3: "PAY_IN_3"
        case .payIn4: "PAY_IN_4"
        case .other(let value): value
        }
    }
}

extension PayPal.PaymentMethodCommon {
    public enum ProductCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case credit
        case paylater
        case payIn3
        case payIn4
        case other(String)
    }
}
