public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CycleExecution: Hashable, Sendable, JSON.Coded {
        public var tenureType: PayPal.CycleExecution.TenureType
        public var sequence: Int64
        public var cyclesCompleted: Int64
        public var cyclesRemaining: Int64?
        public var currentPricingSchemeVersion: Int64?
        public var totalCycles: Int64?

        public init(
            tenureType: PayPal.CycleExecution.TenureType,
            sequence: Int64,
            cyclesCompleted: Int64,
            cyclesRemaining: Int64? = nil,
            currentPricingSchemeVersion: Int64? = nil,
            totalCycles: Int64? = nil
        ) {
            self.tenureType = tenureType
            self.sequence = sequence
            self.cyclesCompleted = cyclesCompleted
            self.cyclesRemaining = cyclesRemaining
            self.currentPricingSchemeVersion = currentPricingSchemeVersion
            self.totalCycles = totalCycles
        }
    }
}

extension PayPal.CycleExecution.TenureType {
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

extension PayPal.CycleExecution {
    public enum TenureType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case regular
        case trial
        case other(String)
    }
}
