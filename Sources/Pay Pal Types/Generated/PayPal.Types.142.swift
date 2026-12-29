public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultBillingCycle: Hashable, Sendable, JSON.Coded {
        public var tenureType: PayPal.VaultBillingCycle.TenureType
        public var pricingScheme: PayPal.PricingScheme?
        public var frequency: JSON?
        public var totalCycles: Int32?
        public var sequence: Int32?
        public var startDate: String?

        public init(
            tenureType: PayPal.VaultBillingCycle.TenureType,
            pricingScheme: PayPal.PricingScheme? = nil,
            frequency: JSON? = nil,
            totalCycles: Int32? = nil,
            sequence: Int32? = nil,
            startDate: String? = nil
        ) {
            self.tenureType = tenureType
            self.pricingScheme = pricingScheme
            self.frequency = frequency
            self.totalCycles = totalCycles
            self.sequence = sequence
            self.startDate = startDate
        }
    }
}

extension PayPal.VaultBillingCycle.TenureType {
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

extension PayPal.VaultBillingCycle {
    public enum TenureType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case regular
        case trial
        case other(String)
    }
}
