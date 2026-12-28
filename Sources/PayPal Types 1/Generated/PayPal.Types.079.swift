public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FindEligibleMethodsRequestCustomerChannel: Hashable, Sendable, JSON.Coded {
        public var browserType: String?
        public var clientOs: String?
        public var deviceType: String?

        public init(browserType: String? = nil, clientOs: String? = nil, deviceType: String? = nil) {
            self.browserType = browserType
            self.clientOs = clientOs
            self.deviceType = deviceType
        }
    }
}
