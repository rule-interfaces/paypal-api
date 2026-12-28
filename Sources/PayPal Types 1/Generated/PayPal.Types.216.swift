public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductDetails: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var productReceived: PayPal.ProductDetails.ProductReceived?
        public var productReceivedTime: String?
        public var expectedDeliveryDate: String?
        public var subReasons: [PayPal.ProductDetails.SubReasons]?
        public var purchaseUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var returnDetails: PayPal.ReturnDetails?

        public init(
            description: String? = nil,
            productReceived: PayPal.ProductDetails.ProductReceived? = nil,
            productReceivedTime: String? = nil,
            expectedDeliveryDate: String? = nil,
            subReasons: [PayPal.ProductDetails.SubReasons]? = nil,
            purchaseUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            returnDetails: PayPal.ReturnDetails? = nil
        ) {
            self.description = description
            self.productReceived = productReceived
            self.productReceivedTime = productReceivedTime
            self.expectedDeliveryDate = expectedDeliveryDate
            self.subReasons = subReasons
            self.purchaseUrl = purchaseUrl
            self.returnDetails = returnDetails
        }
    }
}

extension PayPal.ProductDetails.ProductReceived {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "YES": .yes
            case "NO": .no
            case "RETURNED": .returned
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .yes: "YES"
        case .no: "NO"
        case .returned: "RETURNED"
        case .other(let value): value
        }
    }
}

extension PayPal.ProductDetails.SubReasons {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DAMAGED": .damaged
            case "DIFFERENT": .different
            case "MISSING_PARTS": .missingParts
            case "OTHER": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .damaged: "DAMAGED"
        case .different: "DIFFERENT"
        case .missingParts: "MISSING_PARTS"
        case .other: "OTHER"
        case .otherValue(let value): value
        }
    }
}

extension PayPal.ProductDetails {
    public enum ProductReceived: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case yes
        case no
        case returned
        case other(String)
    }
}

extension PayPal.ProductDetails {
    public enum SubReasons: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case damaged
        case different
        case missingParts
        case other
        case otherValue(String)
    }
}
