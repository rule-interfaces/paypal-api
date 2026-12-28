public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlternateNotificationMethod: Hashable, Sendable, JSON.Coded {
        public var phone: PayPal.Phone?

        public init(phone: PayPal.Phone? = nil) {
            self.phone = phone
        }
    }
}
