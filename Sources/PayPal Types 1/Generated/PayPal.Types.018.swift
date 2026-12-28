public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultLinkDescription: Hashable, Sendable, JSON.Coded {
        public var href: String
        public var rel: String
        public var method: PayPal.VaultLinkDescription.Method?

        public init(href: String, rel: String, method: PayPal.VaultLinkDescription.Method? = nil) {
            self.href = href
            self.rel = rel
            self.method = method
        }
    }
}

extension PayPal.VaultLinkDescription.Method {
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

extension PayPal.VaultLinkDescription {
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
