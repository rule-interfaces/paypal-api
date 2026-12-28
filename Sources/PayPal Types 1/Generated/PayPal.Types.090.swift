public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Connection: Hashable, Sendable, JSON.Coded {
        public var platformName: String?
        public var lastSyncTime: String?
        public var lastSyncStatus: PayPal.Connection.LastSyncStatus?

        public init(platformName: String? = nil, lastSyncTime: String? = nil, lastSyncStatus: PayPal.Connection.LastSyncStatus? = nil) {
            self.platformName = platformName
            self.lastSyncTime = lastSyncTime
            self.lastSyncStatus = lastSyncStatus
        }
    }
}

extension PayPal.Connection.LastSyncStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "IN_PROGRESS": .inProgress
            case "SUCCESS": .success
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "IN_PROGRESS"
        case .success: "SUCCESS"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension PayPal.Connection {
    public enum LastSyncStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case success
        case failed
        case other(String)
    }
}
