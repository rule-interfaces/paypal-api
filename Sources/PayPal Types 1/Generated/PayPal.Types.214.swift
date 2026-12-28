public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentByOtherMeans: Hashable, Sendable, JSON.Coded {
        public var chargeDifferentFromOriginal: Bool?
        public var receivedDuplicate: Bool?
        public var paymentMethod: PayPal.PaymentByOtherMeans.PaymentMethod?
        public var paymentInstrumentSuffix: String?

        public init(chargeDifferentFromOriginal: Bool? = nil, receivedDuplicate: Bool? = nil, paymentMethod: PayPal.PaymentByOtherMeans.PaymentMethod? = nil, paymentInstrumentSuffix: String? = nil) {
            self.chargeDifferentFromOriginal = chargeDifferentFromOriginal
            self.receivedDuplicate = receivedDuplicate
            self.paymentMethod = paymentMethod
            self.paymentInstrumentSuffix = paymentInstrumentSuffix
        }
    }
}

extension PayPal.PaymentByOtherMeans.PaymentMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CASH": .cash
            case "CREDIT_CARD": .creditCard
            case "CHECK": .check
            case "PAYPAL": .paypal
            case "DEBIT_CARD": .debitCard
            case "GIFT_CARD": .giftCard
            case "BANK_TRANSFER": .bankTransfer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cash: "CASH"
        case .creditCard: "CREDIT_CARD"
        case .check: "CHECK"
        case .paypal: "PAYPAL"
        case .debitCard: "DEBIT_CARD"
        case .giftCard: "GIFT_CARD"
        case .bankTransfer: "BANK_TRANSFER"
        case .other(let value): value
        }
    }
}

extension PayPal.PaymentByOtherMeans {
    public enum PaymentMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cash
        case creditCard
        case check
        case paypal
        case debitCard
        case giftCard
        case bankTransfer
        case other(String)
    }
}
