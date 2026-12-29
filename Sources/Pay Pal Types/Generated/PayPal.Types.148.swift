public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncentiveInfo: Hashable, Sendable, JSON.Coded {
        public var incentiveDetails: [PayPal.IncentiveDetail]?

        public init(incentiveDetails: [PayPal.IncentiveDetail]? = nil) {
            self.incentiveDetails = incentiveDetails
        }
    }
}
