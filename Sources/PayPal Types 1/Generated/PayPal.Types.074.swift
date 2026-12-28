public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentsSupplementaryData: Hashable, Sendable, JSON.Coded {
        public var relatedIds: PayPal.RelatedIds?

        public init(relatedIds: PayPal.RelatedIds? = nil) {
            self.relatedIds = relatedIds
        }
    }
}

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentsPayeeBase: Hashable, Sendable, JSON.Coded {
        public var emailAddress: String?
        public var merchantId: String?

        public init(emailAddress: String? = nil, merchantId: String? = nil) {
            self.emailAddress = emailAddress
            self.merchantId = merchantId
        }
    }
}
