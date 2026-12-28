public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionFrequency: Hashable, Sendable, JSON.Coded {
        public var intervalUnit: PayPal.SubscriptionFrequency.IntervalUnit
        public var intervalCount: Int64?

        public init(intervalUnit: PayPal.SubscriptionFrequency.IntervalUnit, intervalCount: Int64? = nil) {
            self.intervalUnit = intervalUnit
            self.intervalCount = intervalCount
        }
    }
}

extension PayPal.SubscriptionFrequency.IntervalUnit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DAY": .day
            case "WEEK": .week
            case "MONTH": .month
            case "YEAR": .year
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .day: "DAY"
        case .week: "WEEK"
        case .month: "MONTH"
        case .year: "YEAR"
        case .other(let value): value
        }
    }
}

extension PayPal.SubscriptionFrequency {
    public enum IntervalUnit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case day
        case week
        case month
        case year
        case other(String)
    }
}
