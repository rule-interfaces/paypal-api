public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct P24: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var email: String?
        public var countryCode: String?
        public var paymentDescriptor: String?
        public var methodId: String?
        public var methodDescription: String?

        public init(name: String? = nil, email: String? = nil, countryCode: String? = nil, paymentDescriptor: String? = nil, methodId: String? = nil, methodDescription: String? = nil) {
            self.name = name
            self.email = email
            self.countryCode = countryCode
            self.paymentDescriptor = paymentDescriptor
            self.methodId = methodId
            self.methodDescription = methodDescription
        }
    }
}
