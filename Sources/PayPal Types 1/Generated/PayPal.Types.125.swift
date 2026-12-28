public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MoneyMovement: Hashable, Sendable, JSON.Coded {
        public var affectedParty: PayPal.MoneyMovement.AffectedParty?
        public var amount: PayPal.Money?
        public var asset: PayPal.Cryptocurrency?
        public var initiatedTime: String?
        public var type: PayPal.MoneyMovement.TypeValue?
        public var reason: PayPal.MoneyMovement.Reason?

        public init(
            affectedParty: PayPal.MoneyMovement.AffectedParty? = nil,
            amount: PayPal.Money? = nil,
            asset: PayPal.Cryptocurrency? = nil,
            initiatedTime: String? = nil,
            type: PayPal.MoneyMovement.TypeValue? = nil,
            reason: PayPal.MoneyMovement.Reason? = nil
        ) {
            self.affectedParty = affectedParty
            self.amount = amount
            self.asset = asset
            self.initiatedTime = initiatedTime
            self.type = type
            self.reason = reason
        }
    }
}

extension PayPal.MoneyMovement.AffectedParty {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SELLER": .seller
            case "BUYER": .buyer
            case "PAYMENT_PROCESSOR": .paymentProcessor
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .seller: "SELLER"
        case .buyer: "BUYER"
        case .paymentProcessor: "PAYMENT_PROCESSOR"
        case .other(let value): value
        }
    }
}

extension PayPal.MoneyMovement.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DEBIT": .debit
            case "CREDIT": .credit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .debit: "DEBIT"
        case .credit: "CREDIT"
        case .other(let value): value
        }
    }
}

extension PayPal.MoneyMovement.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DISPUTE_SETTLEMENT_FEE": .disputeSettlementFee
            case "DISPUTE_SETTLEMENT": .disputeSettlement
            case "DISPUTE_FEE": .disputeFee
            case "CHARGEBACK_FEE": .chargebackFee
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disputeSettlementFee: "DISPUTE_SETTLEMENT_FEE"
        case .disputeSettlement: "DISPUTE_SETTLEMENT"
        case .disputeFee: "DISPUTE_FEE"
        case .chargebackFee: "CHARGEBACK_FEE"
        case .other(let value): value
        }
    }
}

extension PayPal.MoneyMovement {
    public enum AffectedParty: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case seller
        case buyer
        case paymentProcessor
        case other(String)
    }
}

extension PayPal.MoneyMovement {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case debit
        case credit
        case other(String)
    }
}

extension PayPal.MoneyMovement {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disputeSettlementFee
        case disputeSettlement
        case disputeFee
        case chargebackFee
        case other(String)
    }
}
