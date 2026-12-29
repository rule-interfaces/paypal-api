public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PricingScheme: Hashable, Sendable, JSON.Coded {
        public var pricingModel: PayPal.PricingScheme.PricingModel
        public var price: PayPal.Money?
        public var reloadThresholdAmount: PayPal.Money?

        public init(pricingModel: PayPal.PricingScheme.PricingModel, price: PayPal.Money? = nil, reloadThresholdAmount: PayPal.Money? = nil) {
            self.pricingModel = pricingModel
            self.price = price
            self.reloadThresholdAmount = reloadThresholdAmount
        }
    }
}

extension PayPal.PricingScheme.PricingModel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FIXED": .fixed
            case "VARIABLE": .variable
            case "AUTO_RELOAD": .autoReload
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fixed: "FIXED"
        case .variable: "VARIABLE"
        case .autoReload: "AUTO_RELOAD"
        case .other(let value): value
        }
    }
}

extension PayPal.PricingScheme {
    public enum PricingModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixed
        case variable
        case autoReload
        case other(String)
    }
}
