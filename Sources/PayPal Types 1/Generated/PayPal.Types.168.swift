public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemplateMetadata: Hashable, Sendable, JSON.Coded {
        public var createTime: String?
        public var createdBy: String?
        public var lastUpdateTime: String?
        public var lastUpdatedBy: String?

        public init(createTime: String? = nil, createdBy: String? = nil, lastUpdateTime: String? = nil, lastUpdatedBy: String? = nil) {
            self.createTime = createTime
            self.createdBy = createdBy
            self.lastUpdateTime = lastUpdateTime
            self.lastUpdatedBy = lastUpdatedBy
        }
    }
}
