public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemplateSubtotalSetting: Hashable, Sendable, JSON.Coded {
        public var fieldName: PayPal.TemplateSubtotalSetting.FieldName?
        public var displayPreference: PayPal.TemplateDisplayPreference?

        public init(fieldName: PayPal.TemplateSubtotalSetting.FieldName? = nil, displayPreference: PayPal.TemplateDisplayPreference? = nil) {
            self.fieldName = fieldName
            self.displayPreference = displayPreference
        }
    }
}

extension PayPal.TemplateSubtotalSetting.FieldName {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DISCOUNT": .discount
            case "SHIPPING": .shipping
            case "CUSTOM": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .discount: "DISCOUNT"
        case .shipping: "SHIPPING"
        case .custom: "CUSTOM"
        case .other(let value): value
        }
    }
}

extension PayPal.TemplateSubtotalSetting {
    public enum FieldName: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case discount
        case shipping
        case custom
        case other(String)
    }
}
