public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoreInfo: Hashable, Sendable, JSON.Coded {
        public var storeId: String?
        public var terminalId: String?

        public init(storeId: String? = nil, terminalId: String? = nil) {
            self.storeId = storeId
            self.terminalId = terminalId
        }
    }
}
