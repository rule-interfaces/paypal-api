public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemplateDetail: Hashable, Sendable, JSON.Coded {
        public var currencyCode: String
        public var reference: String?
        public var note: String?
        public var termsAndConditions: String?
        public var memo: String?
        public var attachments: [PayPal.FileReference]?
        public var paymentTerm: PayPal.PaymentTerm?
        public var metadata: PayPal.TemplateMetadata?

        public init(
            currencyCode: String,
            reference: String? = nil,
            note: String? = nil,
            termsAndConditions: String? = nil,
            memo: String? = nil,
            attachments: [PayPal.FileReference]? = nil,
            paymentTerm: PayPal.PaymentTerm? = nil,
            metadata: PayPal.TemplateMetadata? = nil
        ) {
            self.currencyCode = currencyCode
            self.reference = reference
            self.note = note
            self.termsAndConditions = termsAndConditions
            self.memo = memo
            self.attachments = attachments
            self.paymentTerm = paymentTerm
            self.metadata = metadata
        }
    }
}
