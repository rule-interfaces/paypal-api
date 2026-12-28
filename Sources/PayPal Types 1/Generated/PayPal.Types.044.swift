public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoredPaymentSource: Hashable, Sendable, JSON.Coded {
        public var paymentInitiator: PayPal.StoredPaymentSource.PaymentInitiator
        public var paymentType: PayPal.StoredPaymentSource.PaymentType
        public var usage: PayPal.StoredPaymentSource.Usage?
        public var previousNetworkTransactionReference: PayPal.NetworkTransactionReference?

        public init(
            paymentInitiator: PayPal.StoredPaymentSource.PaymentInitiator,
            paymentType: PayPal.StoredPaymentSource.PaymentType,
            usage: PayPal.StoredPaymentSource.Usage? = nil,
            previousNetworkTransactionReference: PayPal.NetworkTransactionReference? = nil
        ) {
            self.paymentInitiator = paymentInitiator
            self.paymentType = paymentType
            self.usage = usage
            self.previousNetworkTransactionReference = previousNetworkTransactionReference
        }
    }
}

extension PayPal.StoredPaymentSource.PaymentInitiator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CUSTOMER": .customer
            case "MERCHANT": .merchant
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customer: "CUSTOMER"
        case .merchant: "MERCHANT"
        case .other(let value): value
        }
    }
}

extension PayPal.StoredPaymentSource.PaymentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ONE_TIME": .oneTime
            case "RECURRING": .recurring
            case "UNSCHEDULED": .unscheduled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oneTime: "ONE_TIME"
        case .recurring: "RECURRING"
        case .unscheduled: "UNSCHEDULED"
        case .other(let value): value
        }
    }
}

extension PayPal.StoredPaymentSource.Usage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FIRST": .first
            case "SUBSEQUENT": .subsequent
            case "DERIVED": .derived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .first: "FIRST"
        case .subsequent: "SUBSEQUENT"
        case .derived: "DERIVED"
        case .other(let value): value
        }
    }
}

extension PayPal.StoredPaymentSource {
    public enum PaymentInitiator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customer
        case merchant
        case other(String)
    }
}

extension PayPal.StoredPaymentSource {
    public enum PaymentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oneTime
        case recurring
        case unscheduled
        case other(String)
    }
}

extension PayPal.StoredPaymentSource {
    public enum Usage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case first
        case subsequent
        case derived
        case other(String)
    }
}
