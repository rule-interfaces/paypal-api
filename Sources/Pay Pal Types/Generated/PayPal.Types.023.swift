public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Configuration: Hashable, Sendable, JSON.Coded {
        public var taxCalculatedAfterDiscount: Bool?
        public var taxInclusive: Bool?
        public var allowTip: Bool?
        public var partialPayment: PayPal.PartialPayment?
        public var hasConditionalRule: Bool?
        public var templateId: String?

        public init(
            taxCalculatedAfterDiscount: Bool? = nil,
            taxInclusive: Bool? = nil,
            allowTip: Bool? = nil,
            partialPayment: PayPal.PartialPayment? = nil,
            hasConditionalRule: Bool? = nil,
            templateId: String? = nil
        ) {
            self.taxCalculatedAfterDiscount = taxCalculatedAfterDiscount
            self.taxInclusive = taxInclusive
            self.allowTip = allowTip
            self.partialPayment = partialPayment
            self.hasConditionalRule = hasConditionalRule
            self.templateId = templateId
        }
    }
}
