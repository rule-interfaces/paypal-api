public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UniversalProductCode: Hashable, Sendable, JSON.Coded {
        public var type: PayPal.UniversalProductCode.TypeValue
        public var code: String

        public init(type: PayPal.UniversalProductCode.TypeValue, code: String) {
            self.type = type
            self.code = code
        }
    }
}

extension PayPal.UniversalProductCode.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UPC-A": .upcA
            case "UPC-B": .upcB
            case "UPC-C": .upcC
            case "UPC-D": .upcD
            case "UPC-E": .upcE
            case "UPC-2": .upc2
            case "UPC-5": .upc5
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .upcA: "UPC-A"
        case .upcB: "UPC-B"
        case .upcC: "UPC-C"
        case .upcD: "UPC-D"
        case .upcE: "UPC-E"
        case .upc2: "UPC-2"
        case .upc5: "UPC-5"
        case .other(let value): value
        }
    }
}

extension PayPal.UniversalProductCode {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case upcA
        case upcB
        case upcC
        case upcD
        case upcE
        case upc2
        case upc5
        case other(String)
    }
}
