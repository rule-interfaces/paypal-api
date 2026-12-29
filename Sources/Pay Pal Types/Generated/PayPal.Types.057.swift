public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayoutItemRequest: Hashable, Sendable, JSON.Coded {
        public var amount: PayPal.Currency
        public var receiver: String
        public var recipientType: String?
        public var note: String?
        public var senderItemId: String?
        public var recipientWallet: String?
        public var alternateNotificationMethod: PayPal.AlternateNotificationMethod?
        public var notificationLanguage: String?
        public var applicationContext: PayPal.PayoutApplicationContext?
        public var purpose: PayPal.PayoutItemRequest.Purpose?

        public init(
            amount: PayPal.Currency,
            receiver: String,
            recipientType: String? = nil,
            note: String? = nil,
            senderItemId: String? = nil,
            recipientWallet: String? = nil,
            alternateNotificationMethod: PayPal.AlternateNotificationMethod? = nil,
            notificationLanguage: String? = nil,
            applicationContext: PayPal.PayoutApplicationContext? = nil,
            purpose: PayPal.PayoutItemRequest.Purpose? = nil
        ) {
            self.amount = amount
            self.receiver = receiver
            self.recipientType = recipientType
            self.note = note
            self.senderItemId = senderItemId
            self.recipientWallet = recipientWallet
            self.alternateNotificationMethod = alternateNotificationMethod
            self.notificationLanguage = notificationLanguage
            self.applicationContext = applicationContext
            self.purpose = purpose
        }
    }
}

extension PayPal.PayoutItemRequest.Purpose {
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

extension PayPal.PayoutItemRequest {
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
