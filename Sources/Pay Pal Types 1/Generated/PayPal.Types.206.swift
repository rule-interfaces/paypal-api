public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NativeAppContext: Hashable, Sendable, JSON.Coded {
        public var osType: PayPal.NativeAppContext.OsType?
        public var osVersion: String?

        public init(osType: PayPal.NativeAppContext.OsType? = nil, osVersion: String? = nil) {
            self.osType = osType
            self.osVersion = osVersion
        }
    }
}

extension PayPal.NativeAppContext.OsType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ANDROID": .android
            case "IOS": .ios
            case "OTHER": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .android: "ANDROID"
        case .ios: "IOS"
        case .other: "OTHER"
        case .otherValue(let value): value
        }
    }
}

extension PayPal.NativeAppContext {
    public enum OsType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case android
        case ios
        case other
        case otherValue(String)
    }
}
