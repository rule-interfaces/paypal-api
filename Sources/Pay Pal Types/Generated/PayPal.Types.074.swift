public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemRequest: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var unitAmount: PayPal.Money
        public var quantity: String
        public var tax: PayPal.Money?
        public var description: String?
        public var sku: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var category: PayPal.ItemRequest.Category?
        public var imageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var upc: PayPal.UniversalProductCode?
        public var billingPlan: PayPal.OrderBillingPlan?

        public init(
            name: String,
            unitAmount: PayPal.Money,
            quantity: String,
            tax: PayPal.Money? = nil,
            description: String? = nil,
            sku: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            category: PayPal.ItemRequest.Category? = nil,
            imageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            upc: PayPal.UniversalProductCode? = nil,
            billingPlan: PayPal.OrderBillingPlan? = nil
        ) {
            self.name = name
            self.unitAmount = unitAmount
            self.quantity = quantity
            self.tax = tax
            self.description = description
            self.sku = sku
            self.url = url
            self.category = category
            self.imageUrl = imageUrl
            self.upc = upc
            self.billingPlan = billingPlan
        }
    }
}

extension PayPal.ItemRequest.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DIGITAL_GOODS": .digitalGoods
            case "PHYSICAL_GOODS": .physicalGoods
            case "DONATION": .donation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .digitalGoods: "DIGITAL_GOODS"
        case .physicalGoods: "PHYSICAL_GOODS"
        case .donation: "DONATION"
        case .other(let value): value
        }
    }
}

extension PayPal.ItemRequest {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case digitalGoods
        case physicalGoods
        case donation
        case other(String)
    }
}
