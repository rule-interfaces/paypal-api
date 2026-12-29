public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineItem: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var quantity: String
        public var description: String?
        public var sku: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var imageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var upc: PayPal.UniversalProductCode?
        public var billingPlan: PayPal.OrderBillingPlan?
        public var unitAmount: PayPal.Money?
        public var tax: PayPal.Money?
        public var commodityCode: String?
        public var discountAmount: PayPal.Money?
        public var totalAmount: PayPal.Money?
        public var unitOfMeasure: String?

        public init(
            name: String,
            quantity: String,
            description: String? = nil,
            sku: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            imageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            upc: PayPal.UniversalProductCode? = nil,
            billingPlan: PayPal.OrderBillingPlan? = nil,
            unitAmount: PayPal.Money? = nil,
            tax: PayPal.Money? = nil,
            commodityCode: String? = nil,
            discountAmount: PayPal.Money? = nil,
            totalAmount: PayPal.Money? = nil,
            unitOfMeasure: String? = nil
        ) {
            self.name = name
            self.quantity = quantity
            self.description = description
            self.sku = sku
            self.url = url
            self.imageUrl = imageUrl
            self.upc = upc
            self.billingPlan = billingPlan
            self.unitAmount = unitAmount
            self.tax = tax
            self.commodityCode = commodityCode
            self.discountAmount = discountAmount
            self.totalAmount = totalAmount
            self.unitOfMeasure = unitOfMeasure
        }
    }
}
