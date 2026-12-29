public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerVaultPaymentTokensResponse: Hashable, Sendable, JSON.Coded {
        public var totalItems: Int64?
        public var totalPages: Int64?
        public var customer: PayPal.CustomerVaultPaymentTokensResponse.Customer?
        public var paymentTokens: [PayPal.PaymentTokenResponse]?
        public var links: [PayPal.VaultLinkDescription]?

        public init(
            totalItems: Int64? = nil,
            totalPages: Int64? = nil,
            customer: PayPal.CustomerVaultPaymentTokensResponse.Customer? = nil,
            paymentTokens: [PayPal.PaymentTokenResponse]? = nil,
            links: [PayPal.VaultLinkDescription]? = nil
        ) {
            self.totalItems = totalItems
            self.totalPages = totalPages
            self.customer = customer
            self.paymentTokens = paymentTokens
            self.links = links
        }
    }
}

extension PayPal.CustomerVaultPaymentTokensResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Customer: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var merchantCustomerId: String?

        public init(id: String? = nil, merchantCustomerId: String? = nil) {
            self.id = id
            self.merchantCustomerId = merchantCustomerId
        }
    }
}
