public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayoutItemDetail: Hashable, Sendable, JSON.Coded {
        public var amount: PayPal.Currency
        public var receiver: String
        public var recipientType: PayPal.PayoutItemDetail.RecipientType?
        public var note: String?
        public var senderItemId: String?
        public var recipientName: PayPal.InvoicingName?
        public var recipientWallet: PayPal.PayoutItemDetail.RecipientWallet?
        public var purpose: PayPal.PayoutItemDetail.Purpose?

        public init(
            amount: PayPal.Currency,
            receiver: String,
            recipientType: PayPal.PayoutItemDetail.RecipientType? = nil,
            note: String? = nil,
            senderItemId: String? = nil,
            recipientName: PayPal.InvoicingName? = nil,
            recipientWallet: PayPal.PayoutItemDetail.RecipientWallet? = nil,
            purpose: PayPal.PayoutItemDetail.Purpose? = nil
        ) {
            self.amount = amount
            self.receiver = receiver
            self.recipientType = recipientType
            self.note = note
            self.senderItemId = senderItemId
            self.recipientName = recipientName
            self.recipientWallet = recipientWallet
            self.purpose = purpose
        }
    }
}

extension PayPal.PayoutItemDetail.RecipientType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EMAIL": .email
            case "PHONE": .phone
            case "PAYPAL_ID": .paypalId
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .email: "EMAIL"
        case .phone: "PHONE"
        case .paypalId: "PAYPAL_ID"
        case .other(let value): value
        }
    }
}

extension PayPal.PayoutItemDetail.RecipientWallet {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PAYPAL": .paypal
            case "VENMO": .venmo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .paypal: "PAYPAL"
        case .venmo: "VENMO"
        case .other(let value): value
        }
    }
}

extension PayPal.PayoutItemDetail.Purpose {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AWARDS": .awards
            case "PRIZES": .prizes
            case "DONATIONS": .donations
            case "GOODS": .goods
            case "SERVICES": .services
            case "REBATES": .rebates
            case "CASHBACK": .cashback
            case "DISCOUNTS": .discounts
            case "NON_GOODS_OR_SERVICES": .nonGoodsOrServices
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .awards: "AWARDS"
        case .prizes: "PRIZES"
        case .donations: "DONATIONS"
        case .goods: "GOODS"
        case .services: "SERVICES"
        case .rebates: "REBATES"
        case .cashback: "CASHBACK"
        case .discounts: "DISCOUNTS"
        case .nonGoodsOrServices: "NON_GOODS_OR_SERVICES"
        case .other(let value): value
        }
    }
}

extension PayPal.PayoutItemDetail {
    public enum RecipientType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case phone
        case paypalId
        case other(String)
    }
}

extension PayPal.PayoutItemDetail {
    public enum RecipientWallet: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case paypal
        case venmo
        case other(String)
    }
}

extension PayPal.PayoutItemDetail {
    public enum Purpose: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case awards
        case prizes
        case donations
        case goods
        case services
        case rebates
        case cashback
        case discounts
        case nonGoodsOrServices
        case other(String)
    }
}
