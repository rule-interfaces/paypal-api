public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tax: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var percent: String
        public var amount: PayPal.Money?
        public var taxNote: String?

        public init(name: String, percent: String, amount: PayPal.Money? = nil, taxNote: String? = nil) {
            self.name = name
            self.percent = percent
            self.amount = amount
            self.taxNote = taxNote
        }
    }
}
