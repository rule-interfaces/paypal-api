public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SenderBatchHeader: Hashable, Sendable, JSON.Coded {
        public var senderBatchId: String?
        public var recipientType: String?
        public var emailSubject: String?
        public var emailMessage: String?
        public var note: String?

        public init(senderBatchId: String? = nil, recipientType: String? = nil, emailSubject: String? = nil, emailMessage: String? = nil, note: String? = nil) {
            self.senderBatchId = senderBatchId
            self.recipientType = recipientType
            self.emailSubject = emailSubject
            self.emailMessage = emailMessage
            self.note = note
        }
    }
}
