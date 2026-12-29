public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MerchandizeDisputeProperties: Hashable, Sendable, JSON.Coded {
        public var issueType: PayPal.MerchandizeDisputeProperties.IssueType?
        public var productDetails: PayPal.ProductDetails?
        public var serviceDetails: PayPal.ServiceDetails?
        public var cancellationDetails: PayPal.CancellationDetails?
        public var returnShippingAddress: PayPal.InvoicingAddressPortable?

        @inline(never)
        public init(
            issueType: PayPal.MerchandizeDisputeProperties.IssueType? = nil,
            productDetails: PayPal.ProductDetails? = nil,
            serviceDetails: PayPal.ServiceDetails? = nil,
            cancellationDetails: PayPal.CancellationDetails? = nil,
            returnShippingAddress: PayPal.InvoicingAddressPortable? = nil
        ) {
            self.issueType = issueType
            self.productDetails = productDetails
            self.serviceDetails = serviceDetails
            self.cancellationDetails = cancellationDetails
            self.returnShippingAddress = returnShippingAddress
        }
    }
}

extension PayPal.MerchandizeDisputeProperties.IssueType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PRODUCT": .product
            case "SERVICE": .service
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .product: "PRODUCT"
        case .service: "SERVICE"
        case .other(let value): value
        }
    }
}

extension PayPal.MerchandizeDisputeProperties {
    public enum IssueType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case product
        case service
        case other(String)
    }
}
