public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Patch: Hashable, Sendable, JSON.Coded {
        public var op: PayPal.Patch.Op
        public var path: String?
        public var value: JSON?
        public var from: String?

        public init(op: PayPal.Patch.Op, path: String? = nil, value: JSON? = nil, from: String? = nil) {
            self.op = op
            self.path = path
            self.value = value
            self.from = from
        }
    }
}

extension PayPal.Patch.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "add": .add
            case "remove": .remove
            case "replace": .replace
            case "move": .move
            case "copy": .copy
            case "test": .test
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .add: "add"
        case .remove: "remove"
        case .replace: "replace"
        case .move: "move"
        case .copy: "copy"
        case .test: "test"
        case .other(let value): value
        }
    }
}

extension PayPal.Patch {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case remove
        case replace
        case move
        case copy
        case test
        case other(String)
    }
}
