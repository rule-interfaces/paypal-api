import Coder_Macros
public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinkDescription: Hashable, Sendable, JSON.Coded {
        public var href: String
        public var rel: String
        public var method: PayPal.LinkDescription.Method?
        public var title: String?
        @Named("mediaType")
        public var mediaType: String?
        @Named("encType")
        public var encType: String?
        public var schema: PayPal.LinkSchema?
        @Named("targetSchema")
        public var targetSchema: PayPal.LinkSchema?

        public init(
            href: String,
            rel: String,
            method: PayPal.LinkDescription.Method? = nil,
            title: String? = nil,
            mediaType: String? = nil,
            encType: String? = nil,
            schema: PayPal.LinkSchema? = nil,
            targetSchema: PayPal.LinkSchema? = nil
        ) {
            self.href = href
            self.rel = rel
            self.method = method
            self.title = title
            self.mediaType = mediaType
            self.encType = encType
            self.schema = schema
            self.targetSchema = targetSchema
        }
    }
}

extension PayPal.LinkDescription.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GET": .get
            case "POST": .post
            case "PUT": .put
            case "DELETE": .delete
            case "HEAD": .head
            case "CONNECT": .connect
            case "OPTIONS": .options
            case "PATCH": .patch
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .get: "GET"
        case .post: "POST"
        case .put: "PUT"
        case .delete: "DELETE"
        case .head: "HEAD"
        case .connect: "CONNECT"
        case .options: "OPTIONS"
        case .patch: "PATCH"
        case .other(let value): value
        }
    }
}

extension PayPal.LinkDescription {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case put
        case delete
        case head
        case connect
        case options
        case patch
        case other(String)
    }
}
