public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transaction: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var amountWithBreakdown: PayPal.SubscriptionAmountWithBreakdown
        public var time: String
        public var status: PayPal.Transaction.Status?
        public var payerName: PayPal.Name?
        public var payerEmail: String?

        public init(
            id: String,
            amountWithBreakdown: PayPal.SubscriptionAmountWithBreakdown,
            time: String,
            status: PayPal.Transaction.Status? = nil,
            payerName: PayPal.Name? = nil,
            payerEmail: String? = nil
        ) {
            self.id = id
            self.amountWithBreakdown = amountWithBreakdown
            self.time = time
            self.status = status
            self.payerName = payerName
            self.payerEmail = payerEmail
        }
    }
}

extension PayPal.Transaction.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMPLETED": .completed
            case "DECLINED": .declined
            case "PARTIALLY_REFUNDED": .partiallyRefunded
            case "PENDING": .pending
            case "REFUNDED": .refunded
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .completed: "COMPLETED"
        case .declined: "DECLINED"
        case .partiallyRefunded: "PARTIALLY_REFUNDED"
        case .pending: "PENDING"
        case .refunded: "REFUNDED"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension PayPal.Transaction {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case declined
        case partiallyRefunded
        case pending
        case refunded
        case failed
        case other(String)
    }
}
