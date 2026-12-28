public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DateRange: Hashable, Sendable, JSON.Coded {
        public var start: String
        public var end: String

        public init(start: String, end: String) {
            self.start = start
            self.end = end
        }
    }
}

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DateTimeRange: Hashable, Sendable, JSON.Coded {
        public var start: String
        public var end: String

        public init(start: String, end: String) {
            self.start = start
            self.end = end
        }
    }
}

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Connections: Hashable, Sendable, JSON.Coded {
        public var connections: [PayPal.Connection]?

        public init(connections: [PayPal.Connection]? = nil) {
            self.connections = connections
        }
    }
}
