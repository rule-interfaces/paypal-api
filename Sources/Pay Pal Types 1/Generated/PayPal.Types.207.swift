public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MobileWebContext: Hashable, Sendable, JSON.Coded {
        public var returnFlow: PayPal.MobileWebContext.ReturnFlow?
        public var buyerUserAgent: String?

        public init(returnFlow: PayPal.MobileWebContext.ReturnFlow? = nil, buyerUserAgent: String? = nil) {
            self.returnFlow = returnFlow
            self.buyerUserAgent = buyerUserAgent
        }
    }
}

extension PayPal.MobileWebContext.ReturnFlow {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTO": .auto
            case "MANUAL": .manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "AUTO"
        case .manual: "MANUAL"
        case .other(let value): value
        }
    }
}

extension PayPal.MobileWebContext {
    public enum ReturnFlow: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case manual
        case other(String)
    }
}
