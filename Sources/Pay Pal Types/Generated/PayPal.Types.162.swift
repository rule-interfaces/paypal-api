public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreditNotProcessed: Hashable, Sendable, JSON.Coded {
        public var issueType: PayPal.CreditNotProcessed.IssueType?
        public var expectedRefund: PayPal.Money?
        public var cancellationDetails: PayPal.CancellationDetails?
        public var productDetails: PayPal.ProductDetails?
        public var serviceDetails: PayPal.ServiceDetails?
        public var agreedRefundDetails: PayPal.AgreedRefundDetails?

        public init(
            issueType: PayPal.CreditNotProcessed.IssueType? = nil,
            expectedRefund: PayPal.Money? = nil,
            cancellationDetails: PayPal.CancellationDetails? = nil,
            productDetails: PayPal.ProductDetails? = nil,
            serviceDetails: PayPal.ServiceDetails? = nil,
            agreedRefundDetails: PayPal.AgreedRefundDetails? = nil
        ) {
            self.issueType = issueType
            self.expectedRefund = expectedRefund
            self.cancellationDetails = cancellationDetails
            self.productDetails = productDetails
            self.serviceDetails = serviceDetails
            self.agreedRefundDetails = agreedRefundDetails
        }
    }
}

extension PayPal.CreditNotProcessed.IssueType {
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

extension PayPal.CreditNotProcessed {
    public enum IssueType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case product
        case service
        case other(String)
    }
}
