public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplePayPaymentData: Hashable, Sendable, JSON.Coded {
        public var cryptogram: String?
        public var eciIndicator: String?
        public var emvData: String?
        public var pin: String?

        public init(cryptogram: String? = nil, eciIndicator: String? = nil, emvData: String? = nil, pin: String? = nil) {
            self.cryptogram = cryptogram
            self.eciIndicator = eciIndicator
            self.emvData = emvData
            self.pin = pin
        }
    }
}
