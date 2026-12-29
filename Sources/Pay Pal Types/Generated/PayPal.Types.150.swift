public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingCycle: Hashable, Sendable, JSON.Coded {
        public var tenureType: PayPal.BillingCycle.TenureType
        public var pricingScheme: PayPal.PricingScheme?
        public var totalCycles: Int64?
        public var sequence: Int64?
        public var startDate: String?

        public init(tenureType: PayPal.BillingCycle.TenureType, pricingScheme: PayPal.PricingScheme? = nil, totalCycles: Int64? = nil, sequence: Int64? = nil, startDate: String? = nil) {
            self.tenureType = tenureType
            self.pricingScheme = pricingScheme
            self.totalCycles = totalCycles
            self.sequence = sequence
            self.startDate = startDate
        }
    }
}

extension PayPal.BillingCycle.TenureType {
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

extension PayPal.BillingCycle {
    public enum TenureType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case regular
        case trial
        case other(String)
    }
}
