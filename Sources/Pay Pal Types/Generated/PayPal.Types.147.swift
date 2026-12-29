public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CartInfo: Hashable, Sendable, JSON.Coded {
        public var itemDetails: [PayPal.ItemDetail]?
        public var taxInclusive: Bool?
        public var paypalInvoiceId: String?

        public init(itemDetails: [PayPal.ItemDetail]? = nil, taxInclusive: Bool? = nil, paypalInvoiceId: String? = nil) {
            self.itemDetails = itemDetails
            self.taxInclusive = taxInclusive
            self.paypalInvoiceId = paypalInvoiceId
        }
    }
}
