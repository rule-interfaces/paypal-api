public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultCustomer: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var merchantCustomerId: String?

        public init(id: String? = nil, merchantCustomerId: String? = nil) {
            self.id = id
            self.merchantCustomerId = merchantCustomerId
        }
    }
}
