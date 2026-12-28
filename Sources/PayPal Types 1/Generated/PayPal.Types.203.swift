public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ParticipantMetadata: Hashable, Sendable, JSON.Coded {
        public var ipAddress: String?

        public init(ipAddress: String? = nil) {
            self.ipAddress = ipAddress
        }
    }
}
