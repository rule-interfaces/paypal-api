public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionPricingScheme: Hashable, Sendable, JSON.Coded {
        public var version: Int64?
        public var fixedPrice: PayPal.Money?
        public var pricingModel: PayPal.SubscriptionPricingScheme.PricingModel?
        public var tiers: [PayPal.PricingTier]?
        public var createTime: String?
        public var updateTime: String?

        public init(
            version: Int64? = nil,
            fixedPrice: PayPal.Money? = nil,
            pricingModel: PayPal.SubscriptionPricingScheme.PricingModel? = nil,
            tiers: [PayPal.PricingTier]? = nil,
            createTime: String? = nil,
            updateTime: String? = nil
        ) {
            self.version = version
            self.fixedPrice = fixedPrice
            self.pricingModel = pricingModel
            self.tiers = tiers
            self.createTime = createTime
            self.updateTime = updateTime
        }
    }
}

extension PayPal.SubscriptionPricingScheme.PricingModel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VOLUME": .volume
            case "TIERED": .tiered
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .volume: "VOLUME"
        case .tiered: "TIERED"
        case .other(let value): value
        }
    }
}

extension PayPal.SubscriptionPricingScheme {
    public enum PricingModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case volume
        case tiered
        case other(String)
    }
}
