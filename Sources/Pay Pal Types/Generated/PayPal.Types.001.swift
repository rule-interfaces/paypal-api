public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PurchaseUnitRequest: Hashable, Sendable, JSON.Coded {
        public var amount: PayPal.AmountWithBreakdown
        public var referenceId: String?
        public var payee: PayPal.Payee?
        public var paymentInstruction: PayPal.PaymentInstruction?
        public var description: String?
        public var customId: String?
        public var invoiceId: String?
        public var softDescriptor: String?
        public var items: [PayPal.ItemRequest]?
        public var shipping: PayPal.ShippingDetail?
        public var supplementaryData: PayPal.SupplementaryData?

        @inline(never)
        public init(
            amount: PayPal.AmountWithBreakdown,
            referenceId: String? = nil,
            payee: PayPal.Payee? = nil,
            paymentInstruction: PayPal.PaymentInstruction? = nil,
            description: String? = nil,
            customId: String? = nil,
            invoiceId: String? = nil,
            softDescriptor: String? = nil,
            items: [PayPal.ItemRequest]? = nil,
            shipping: PayPal.ShippingDetail? = nil,
            supplementaryData: PayPal.SupplementaryData? = nil
        ) {
            self.amount = amount
            self.referenceId = referenceId
            self.payee = payee
            self.paymentInstruction = paymentInstruction
            self.description = description
            self.customId = customId
            self.invoiceId = invoiceId
            self.softDescriptor = softDescriptor
            self.items = items
            self.shipping = shipping
            self.supplementaryData = supplementaryData
        }
    }
}
