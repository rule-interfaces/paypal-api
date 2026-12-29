public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemplateInfo: Hashable, Sendable, JSON.Coded {
        public var detail: PayPal.TemplateDetail?
        public var invoicer: PayPal.InvoicerInfo?
        public var primaryRecipients: [PayPal.RecipientInfo]?
        public var additionalRecipients: [String]?
        public var items: [PayPal.InvoicingItem]?
        public var configuration: PayPal.TemplateConfiguration?
        public var amount: PayPal.AmountSummaryDetail?
        public var dueAmount: PayPal.Money?

        @inline(never)
        public init(
            detail: PayPal.TemplateDetail? = nil,
            invoicer: PayPal.InvoicerInfo? = nil,
            primaryRecipients: [PayPal.RecipientInfo]? = nil,
            additionalRecipients: [String]? = nil,
            items: [PayPal.InvoicingItem]? = nil,
            configuration: PayPal.TemplateConfiguration? = nil,
            amount: PayPal.AmountSummaryDetail? = nil,
            dueAmount: PayPal.Money? = nil
        ) {
            self.detail = detail
            self.invoicer = invoicer
            self.primaryRecipients = primaryRecipients
            self.additionalRecipients = additionalRecipients
            self.items = items
            self.configuration = configuration
            self.amount = amount
            self.dueAmount = dueAmount
        }
    }
}
