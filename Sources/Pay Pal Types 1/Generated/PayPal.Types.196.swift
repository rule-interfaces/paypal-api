public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShippingInfo: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var method: String?
        public var address: PayPal.Address?
        public var secondaryShippingAddress: PayPal.Address?

        public init(name: String? = nil, method: String? = nil, address: PayPal.Address? = nil, secondaryShippingAddress: PayPal.Address? = nil) {
            self.name = name
            self.method = method
            self.address = address
            self.secondaryShippingAddress = secondaryShippingAddress
        }
    }
}
