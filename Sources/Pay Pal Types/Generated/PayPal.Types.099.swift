public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemplateItemSetting: Hashable, Sendable, JSON.Coded {
        public var fieldName: PayPal.TemplateItemSetting.FieldName?
        public var displayPreference: PayPal.TemplateDisplayPreference?

        public init(fieldName: PayPal.TemplateItemSetting.FieldName? = nil, displayPreference: PayPal.TemplateDisplayPreference? = nil) {
            self.fieldName = fieldName
            self.displayPreference = displayPreference
        }
    }
}

extension PayPal.TemplateItemSetting.FieldName {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ITEMS_QUANTITY": .itemsQuantity
            case "ITEMS_DESCRIPTION": .itemsDescription
            case "ITEMS_DATE": .itemsDate
            case "ITEMS_DISCOUNT": .itemsDiscount
            case "ITEMS_TAX": .itemsTax
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .itemsQuantity: "ITEMS_QUANTITY"
        case .itemsDescription: "ITEMS_DESCRIPTION"
        case .itemsDate: "ITEMS_DATE"
        case .itemsDiscount: "ITEMS_DISCOUNT"
        case .itemsTax: "ITEMS_TAX"
        case .other(let value): value
        }
    }
}

extension PayPal.TemplateItemSetting {
    public enum FieldName: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case itemsQuantity
        case itemsDescription
        case itemsDate
        case itemsDiscount
        case itemsTax
        case other(String)
    }
}
