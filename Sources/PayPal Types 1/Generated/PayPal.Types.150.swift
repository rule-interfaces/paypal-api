public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PhoneNumber: Hashable, Sendable, JSON.Coded {
        public var nationalNumber: String

        public init(nationalNumber: String) {
            self.nationalNumber = nationalNumber
        }
    }
}
