public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceDetails: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var serviceStarted: PayPal.ServiceDetails.ServiceStarted?
        public var note: String?
        public var subReasons: [PayPal.ServiceDetails.SubReasons]?
        public var purchaseUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            description: String? = nil,
            serviceStarted: PayPal.ServiceDetails.ServiceStarted? = nil,
            note: String? = nil,
            subReasons: [PayPal.ServiceDetails.SubReasons]? = nil,
            purchaseUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.description = description
            self.serviceStarted = serviceStarted
            self.note = note
            self.subReasons = subReasons
            self.purchaseUrl = purchaseUrl
        }
    }
}

extension PayPal.ServiceDetails.ServiceStarted {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "YES": .yes
            case "NO": .no
            case "CANCELLED": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .yes: "YES"
        case .no: "NO"
        case .cancelled: "CANCELLED"
        case .other(let value): value
        }
    }
}

extension PayPal.ServiceDetails.SubReasons {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DAMAGED": .damaged
            case "DIFFERENT": .different
            case "INCOMPLETE": .incomplete
            case "OTHER": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .damaged: "DAMAGED"
        case .different: "DIFFERENT"
        case .incomplete: "INCOMPLETE"
        case .other: "OTHER"
        case .otherValue(let value): value
        }
    }
}

extension PayPal.ServiceDetails {
    public enum ServiceStarted: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case yes
        case no
        case cancelled
        case other(String)
    }
}

extension PayPal.ServiceDetails {
    public enum SubReasons: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case damaged
        case different
        case incomplete
        case other
        case otherValue(String)
    }
}
