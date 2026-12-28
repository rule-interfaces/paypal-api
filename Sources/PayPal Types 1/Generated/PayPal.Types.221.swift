public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncentiveDetail: Hashable, Sendable, JSON.Coded {
        public var incentiveType: String?
        public var incentiveCode: String?
        public var incentiveAmount: PayPal.Money?
        public var incentiveProgramCode: String?

        public init(incentiveType: String? = nil, incentiveCode: String? = nil, incentiveAmount: PayPal.Money? = nil, incentiveProgramCode: String? = nil) {
            self.incentiveType = incentiveType
            self.incentiveCode = incentiveCode
            self.incentiveAmount = incentiveAmount
            self.incentiveProgramCode = incentiveProgramCode
        }
    }
}
