public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var createTime: String?
        public var createdBy: String?
        public var lastUpdateTime: String?
        public var lastUpdatedBy: String?
        public var cancelTime: String?
        public var cancelledBy: String?
        public var firstSentTime: String?
        public var lastSentTime: String?
        public var lastSentBy: String?
        public var createdByFlow: PayPal.Metadata.CreatedByFlow?
        public var recipientViewUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var invoicerViewUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            createTime: String? = nil,
            createdBy: String? = nil,
            lastUpdateTime: String? = nil,
            lastUpdatedBy: String? = nil,
            cancelTime: String? = nil,
            cancelledBy: String? = nil,
            firstSentTime: String? = nil,
            lastSentTime: String? = nil,
            lastSentBy: String? = nil,
            createdByFlow: PayPal.Metadata.CreatedByFlow? = nil,
            recipientViewUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            invoicerViewUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.createTime = createTime
            self.createdBy = createdBy
            self.lastUpdateTime = lastUpdateTime
            self.lastUpdatedBy = lastUpdatedBy
            self.cancelTime = cancelTime
            self.cancelledBy = cancelledBy
            self.firstSentTime = firstSentTime
            self.lastSentTime = lastSentTime
            self.lastSentBy = lastSentBy
            self.createdByFlow = createdByFlow
            self.recipientViewUrl = recipientViewUrl
            self.invoicerViewUrl = invoicerViewUrl
        }
    }
}

extension PayPal.Metadata.CreatedByFlow {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MULTIPLE_RECIPIENTS_GROUP": .multipleRecipientsGroup
            case "BATCH": .batch
            case "REGULAR_SINGLE": .regularSingle
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .multipleRecipientsGroup: "MULTIPLE_RECIPIENTS_GROUP"
        case .batch: "BATCH"
        case .regularSingle: "REGULAR_SINGLE"
        case .other(let value): value
        }
    }
}

extension PayPal.Metadata {
    public enum CreatedByFlow: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case multipleRecipientsGroup
        case batch
        case regularSingle
        case other(String)
    }
}
