public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Message: Hashable, Sendable, JSON.Coded {
        public var postedBy: PayPal.Message.PostedBy?
        public var timePosted: String?
        public var content: String?
        public var documents: [PayPal.Document]?

        public init(postedBy: PayPal.Message.PostedBy? = nil, timePosted: String? = nil, content: String? = nil, documents: [PayPal.Document]? = nil) {
            self.postedBy = postedBy
            self.timePosted = timePosted
            self.content = content
            self.documents = documents
        }
    }
}

extension PayPal.Message.PostedBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BUYER": .buyer
            case "SELLER": .seller
            case "ARBITER": .arbiter
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .buyer: "BUYER"
        case .seller: "SELLER"
        case .arbiter: "ARBITER"
        case .other(let value): value
        }
    }
}

extension PayPal.Message {
    public enum PostedBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buyer
        case seller
        case arbiter
        case other(String)
    }
}
