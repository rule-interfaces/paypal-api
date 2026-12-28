public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FundMovement: Hashable, Sendable, JSON.Coded {
        public var party: PayPal.FundMovement.Party?
        public var amount: PayPal.Money?
        public var asset: PayPal.Cryptocurrency?
        public var initiatedTime: String?
        public var type: PayPal.FundMovement.TypeValue?
        public var reason: PayPal.FundMovement.Reason?

        public init(
            party: PayPal.FundMovement.Party? = nil,
            amount: PayPal.Money? = nil,
            asset: PayPal.Cryptocurrency? = nil,
            initiatedTime: String? = nil,
            type: PayPal.FundMovement.TypeValue? = nil,
            reason: PayPal.FundMovement.Reason? = nil
        ) {
            self.party = party
            self.amount = amount
            self.asset = asset
            self.initiatedTime = initiatedTime
            self.type = type
            self.reason = reason
        }
    }
}

extension PayPal.FundMovement.Party {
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

extension PayPal.FundMovement.TypeValue {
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

extension PayPal.FundMovement.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "REVERSED_TRANSACTION_FEE": .reversedTransactionFee
            case "DISPUTE_SETTLEMENT": .disputeSettlement
            case "DISPUTE_FEE": .disputeFee
            case "CHARGEBACK_FEE": .chargebackFee
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .reversedTransactionFee: "REVERSED_TRANSACTION_FEE"
        case .disputeSettlement: "DISPUTE_SETTLEMENT"
        case .disputeFee: "DISPUTE_FEE"
        case .chargebackFee: "CHARGEBACK_FEE"
        case .other(let value): value
        }
    }
}

extension PayPal.FundMovement {
    public enum Party: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case seller
        case buyer
        case paymentProcessor
        case other(String)
    }
}

extension PayPal.FundMovement {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case debit
        case credit
        case other(String)
    }
}

extension PayPal.FundMovement {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reversedTransactionFee
        case disputeSettlement
        case disputeFee
        case chargebackFee
        case other(String)
    }
}
