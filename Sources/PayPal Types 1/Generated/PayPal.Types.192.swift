public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayoutSenderBatchHeader: Hashable, Sendable, JSON.Coded {
        public var senderBatchId: String?
        public var recipientType: PayPal.PayoutSenderBatchHeader.RecipientType?
        public var emailSubject: String?
        public var emailMessage: String?

        public init(senderBatchId: String? = nil, recipientType: PayPal.PayoutSenderBatchHeader.RecipientType? = nil, emailSubject: String? = nil, emailMessage: String? = nil) {
            self.senderBatchId = senderBatchId
            self.recipientType = recipientType
            self.emailSubject = emailSubject
            self.emailMessage = emailMessage
        }
    }
}

extension PayPal.PayoutSenderBatchHeader.RecipientType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EMAIL": .email
            case "PHONE": .phone
            case "PAYPAL_ID": .paypalId
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .email: "EMAIL"
        case .phone: "PHONE"
        case .paypalId: "PAYPAL_ID"
        case .other(let value): value
        }
    }
}

extension PayPal.PayoutSenderBatchHeader {
    public enum RecipientType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case phone
        case paypalId
        case other(String)
    }
}
