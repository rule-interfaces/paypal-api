public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoiceDetail: Hashable, Sendable, JSON.Coded {
        public var currencyCode: String
        public var reference: String?
        public var note: String?
        public var termsAndConditions: String?
        public var memo: String?
        public var attachments: [PayPal.FileReference]?
        public var invoiceNumber: String?
        public var invoiceDate: String?
        public var paymentTerm: PayPal.InvoicePaymentTerm?
        public var metadata: PayPal.Metadata?

        public init(
            currencyCode: String,
            reference: String? = nil,
            note: String? = nil,
            termsAndConditions: String? = nil,
            memo: String? = nil,
            attachments: [PayPal.FileReference]? = nil,
            invoiceNumber: String? = nil,
            invoiceDate: String? = nil,
            paymentTerm: PayPal.InvoicePaymentTerm? = nil,
            metadata: PayPal.Metadata? = nil
        ) {
            self.currencyCode = currencyCode
            self.reference = reference
            self.note = note
            self.termsAndConditions = termsAndConditions
            self.memo = memo
            self.attachments = attachments
            self.invoiceNumber = invoiceNumber
            self.invoiceDate = invoiceDate
            self.paymentTerm = paymentTerm
            self.metadata = metadata
        }
    }
}
