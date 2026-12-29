public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PurchaseUnit: Hashable, Sendable, JSON.Coded {
        public var referenceId: String?
        public var amount: PayPal.AmountWithBreakdown?
        public var payee: PayPal.Payee?
        public var paymentInstruction: PayPal.PaymentInstruction?
        public var description: String?
        public var customId: String?
        public var invoiceId: String?
        public var id: String?
        public var softDescriptor: String?
        public var items: [PayPal.Item]?
        public var shipping: PayPal.ShippingWithTrackingDetails?
        public var supplementaryData: PayPal.SupplementaryData?
        public var payments: PayPal.PaymentCollection?

        @inline(never)
        public init(
            referenceId: String? = nil,
            amount: PayPal.AmountWithBreakdown? = nil,
            payee: PayPal.Payee? = nil,
            paymentInstruction: PayPal.PaymentInstruction? = nil,
            description: String? = nil,
            customId: String? = nil,
            invoiceId: String? = nil,
            id: String? = nil,
            softDescriptor: String? = nil,
            items: [PayPal.Item]? = nil,
            shipping: PayPal.ShippingWithTrackingDetails? = nil,
            supplementaryData: PayPal.SupplementaryData? = nil,
            payments: PayPal.PaymentCollection? = nil
        ) {
            self.referenceId = referenceId
            self.amount = amount
            self.payee = payee
            self.paymentInstruction = paymentInstruction
            self.description = description
            self.customId = customId
            self.invoiceId = invoiceId
            self.id = id
            self.softDescriptor = softDescriptor
            self.items = items
            self.shipping = shipping
            self.supplementaryData = supplementaryData
            self.payments = payments
        }
    }
}
