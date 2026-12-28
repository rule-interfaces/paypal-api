public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommunicationDetails: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var note: String?
        public var timePosted: String?

        public init(email: String? = nil, note: String? = nil, timePosted: String? = nil) {
            self.email = email
            self.note = note
            self.timePosted = timePosted
        }
    }
}
