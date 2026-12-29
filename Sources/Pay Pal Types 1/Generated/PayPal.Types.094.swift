public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BirthDetails: Hashable, Sendable, JSON.Coded {
        public var dateOfBirth: String

        public init(dateOfBirth: String) {
            self.dateOfBirth = dateOfBirth
        }
    }
}
