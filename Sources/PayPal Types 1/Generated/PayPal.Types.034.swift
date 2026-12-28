public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventTypeList: Hashable, Sendable, JSON.Coded {
        public var eventTypes: [PayPal.EventType]?

        public init(eventTypes: [PayPal.EventType]? = nil) {
            self.eventTypes = eventTypes
        }
    }
}

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventType: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var status: String?
        public var resourceVersions: [String]?

        public init(name: String, description: String? = nil, status: String? = nil, resourceVersions: [String]? = nil) {
            self.name = name
            self.description = description
            self.status = status
            self.resourceVersions = resourceVersions
        }
    }
}
