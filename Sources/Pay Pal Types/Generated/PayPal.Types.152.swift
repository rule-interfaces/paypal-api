public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tracker: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var status: PayPal.Tracker.Status?
        public var items: [PayPal.TrackerItem]?
        public var links: [PayPal.RequestLink]?
        public var createTime: String?
        public var updateTime: String?

        public init(
            id: String? = nil,
            status: PayPal.Tracker.Status? = nil,
            items: [PayPal.TrackerItem]? = nil,
            links: [PayPal.RequestLink]? = nil,
            createTime: String? = nil,
            updateTime: String? = nil
        ) {
            self.id = id
            self.status = status
            self.items = items
            self.links = links
            self.createTime = createTime
            self.updateTime = updateTime
        }
    }
}

extension PayPal.Tracker.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CANCELLED": .cancelled
            case "SHIPPED": .shipped
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cancelled: "CANCELLED"
        case .shipped: "SHIPPED"
        case .other(let value): value
        }
    }
}

extension PayPal.Tracker {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cancelled
        case shipped
        case other(String)
    }
}
