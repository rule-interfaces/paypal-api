public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionBillingCycle: Hashable, Sendable, JSON.Coded {
        public var frequency: PayPal.SubscriptionFrequency
        public var tenureType: PayPal.SubscriptionBillingCycle.TenureType
        public var sequence: Int64
        public var pricingScheme: PayPal.SubscriptionPricingScheme?
        public var totalCycles: Int64?

        public init(
            frequency: PayPal.SubscriptionFrequency,
            tenureType: PayPal.SubscriptionBillingCycle.TenureType,
            sequence: Int64,
            pricingScheme: PayPal.SubscriptionPricingScheme? = nil,
            totalCycles: Int64? = nil
        ) {
            self.frequency = frequency
            self.tenureType = tenureType
            self.sequence = sequence
            self.pricingScheme = pricingScheme
            self.totalCycles = totalCycles
        }
    }
}

extension PayPal.SubscriptionBillingCycle.TenureType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "REGULAR": .regular
            case "TRIAL": .trial
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .regular: "REGULAR"
        case .trial: "TRIAL"
        case .other(let value): value
        }
    }
}

extension PayPal.SubscriptionBillingCycle {
    public enum TenureType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case regular
        case trial
        case other(String)
    }
}
