public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BusinessIndustry: Hashable, Sendable, JSON.Coded {
        public var category: String
        public var mccCode: String
        public var subcategory: String

        public init(category: String, mccCode: String, subcategory: String) {
            self.category = category
            self.mccCode = mccCode
            self.subcategory = subcategory
        }
    }
}
