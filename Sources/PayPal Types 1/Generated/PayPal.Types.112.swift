public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultBinDetails: Hashable, Sendable, JSON.Coded {
        public var bin: String?
        public var issuingBank: String?
        public var binCountryCode: String?
        public var products: [String]?

        public init(bin: String? = nil, issuingBank: String? = nil, binCountryCode: String? = nil, products: [String]? = nil) {
            self.bin = bin
            self.issuingBank = issuingBank
            self.binCountryCode = binCountryCode
            self.products = products
        }
    }
}
