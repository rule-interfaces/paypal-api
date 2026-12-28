public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AcknowledgeReturnItemResponseOptions: Hashable, Sendable, JSON.Coded {
        public var acknowledgementTypes: [PayPal.AcknowledgeReturnItemResponseOptions.AcknowledgementTypes]?

        public init(acknowledgementTypes: [PayPal.AcknowledgeReturnItemResponseOptions.AcknowledgementTypes]? = nil) {
            self.acknowledgementTypes = acknowledgementTypes
        }
    }
}

extension PayPal.AcknowledgeReturnItemResponseOptions.AcknowledgementTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ITEM_RECEIVED": .itemReceived
            case "ITEM_NOT_RECEIVED": .itemNotReceived
            case "DAMAGED": .damaged
            case "EMPTY_PACKAGE_OR_DIFFERENT": .emptyPackageOrDifferent
            case "MISSING_ITEMS": .missingItems
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .itemReceived: "ITEM_RECEIVED"
        case .itemNotReceived: "ITEM_NOT_RECEIVED"
        case .damaged: "DAMAGED"
        case .emptyPackageOrDifferent: "EMPTY_PACKAGE_OR_DIFFERENT"
        case .missingItems: "MISSING_ITEMS"
        case .other(let value): value
        }
    }
}

extension PayPal.AcknowledgeReturnItemResponseOptions {
    public enum AcknowledgementTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case itemReceived
        case itemNotReceived
        case damaged
        case emptyPackageOrDifferent
        case missingItems
        case other(String)
    }
}
