public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FailedPaymentDetails: Hashable, Sendable, JSON.Coded {
        public var amount: PayPal.Money
        public var time: String
        public var reasonCode: PayPal.FailedPaymentDetails.ReasonCode?
        public var nextPaymentRetryTime: String?

        public init(amount: PayPal.Money, time: String, reasonCode: PayPal.FailedPaymentDetails.ReasonCode? = nil, nextPaymentRetryTime: String? = nil) {
            self.amount = amount
            self.time = time
            self.reasonCode = reasonCode
            self.nextPaymentRetryTime = nextPaymentRetryTime
        }
    }
}

extension PayPal.FailedPaymentDetails.ReasonCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PAYMENT_DENIED": .paymentDenied
            case "INTERNAL_SERVER_ERROR": .internalServerError
            case "PAYEE_ACCOUNT_RESTRICTED": .payeeAccountRestricted
            case "PAYER_ACCOUNT_RESTRICTED": .payerAccountRestricted
            case "PAYER_CANNOT_PAY": .payerCannotPay
            case "SENDING_LIMIT_EXCEEDED": .sendingLimitExceeded
            case "TRANSACTION_RECEIVING_LIMIT_EXCEEDED": .transactionReceivingLimitExceeded
            case "CURRENCY_MISMATCH": .currencyMismatch
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .paymentDenied: "PAYMENT_DENIED"
        case .internalServerError: "INTERNAL_SERVER_ERROR"
        case .payeeAccountRestricted: "PAYEE_ACCOUNT_RESTRICTED"
        case .payerAccountRestricted: "PAYER_ACCOUNT_RESTRICTED"
        case .payerCannotPay: "PAYER_CANNOT_PAY"
        case .sendingLimitExceeded: "SENDING_LIMIT_EXCEEDED"
        case .transactionReceivingLimitExceeded: "TRANSACTION_RECEIVING_LIMIT_EXCEEDED"
        case .currencyMismatch: "CURRENCY_MISMATCH"
        case .other(let value): value
        }
    }
}

extension PayPal.FailedPaymentDetails {
    public enum ReasonCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case paymentDenied
        case internalServerError
        case payeeAccountRestricted
        case payerAccountRestricted
        case payerCannotPay
        case sendingLimitExceeded
        case transactionReceivingLimitExceeded
        case currencyMismatch
        case other(String)
    }
}
