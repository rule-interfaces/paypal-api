public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FinancialInstruments: Hashable, Sendable, JSON.Coded {
        public var banks: [PayPal.Bank]?

        public init(banks: [PayPal.Bank]? = nil) {
            self.banks = banks
        }
    }
}
