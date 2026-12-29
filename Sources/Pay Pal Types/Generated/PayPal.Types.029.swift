public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemplateSettings: Hashable, Sendable, JSON.Coded {
        public var templateItemSettings: [PayPal.TemplateItemSetting]?
        public var templateSubtotalSettings: [PayPal.TemplateSubtotalSetting]?

        public init(templateItemSettings: [PayPal.TemplateItemSetting]? = nil, templateSubtotalSettings: [PayPal.TemplateSubtotalSetting]? = nil) {
            self.templateItemSettings = templateItemSettings
            self.templateSubtotalSettings = templateSubtotalSettings
        }
    }
}
