public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemDetail: Hashable, Sendable, JSON.Coded {
        public var itemCode: String?
        public var itemName: String?
        public var itemDescription: String?
        public var itemOptions: String?
        public var itemQuantity: String?
        public var itemUnitPrice: PayPal.Money?
        public var itemAmount: PayPal.Money?
        public var discountAmount: PayPal.Money?
        public var adjustmentAmount: PayPal.Money?
        public var giftWrapAmount: PayPal.Money?
        public var taxPercentage: String?
        public var taxAmounts: [PayPal.ItemDetailTaxAmount]?
        public var basicShippingAmount: PayPal.Money?
        public var extraShippingAmount: PayPal.Money?
        public var handlingAmount: PayPal.Money?
        public var insuranceAmount: PayPal.Money?
        public var totalItemAmount: PayPal.Money?
        public var invoiceNumber: String?
        public var checkoutOptions: [PayPal.CheckoutOption]?

        public init(
            itemCode: String? = nil,
            itemName: String? = nil,
            itemDescription: String? = nil,
            itemOptions: String? = nil,
            itemQuantity: String? = nil,
            itemUnitPrice: PayPal.Money? = nil,
            itemAmount: PayPal.Money? = nil,
            discountAmount: PayPal.Money? = nil,
            adjustmentAmount: PayPal.Money? = nil,
            giftWrapAmount: PayPal.Money? = nil,
            taxPercentage: String? = nil,
            taxAmounts: [PayPal.ItemDetailTaxAmount]? = nil,
            basicShippingAmount: PayPal.Money? = nil,
            extraShippingAmount: PayPal.Money? = nil,
            handlingAmount: PayPal.Money? = nil,
            insuranceAmount: PayPal.Money? = nil,
            totalItemAmount: PayPal.Money? = nil,
            invoiceNumber: String? = nil,
            checkoutOptions: [PayPal.CheckoutOption]? = nil
        ) {
            self.itemCode = itemCode
            self.itemName = itemName
            self.itemDescription = itemDescription
            self.itemOptions = itemOptions
            self.itemQuantity = itemQuantity
            self.itemUnitPrice = itemUnitPrice
            self.itemAmount = itemAmount
            self.discountAmount = discountAmount
            self.adjustmentAmount = adjustmentAmount
            self.giftWrapAmount = giftWrapAmount
            self.taxPercentage = taxPercentage
            self.taxAmounts = taxAmounts
            self.basicShippingAmount = basicShippingAmount
            self.extraShippingAmount = extraShippingAmount
            self.handlingAmount = handlingAmount
            self.insuranceAmount = insuranceAmount
            self.totalItemAmount = totalItemAmount
            self.invoiceNumber = invoiceNumber
            self.checkoutOptions = checkoutOptions
        }
    }
}
