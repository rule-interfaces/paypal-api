public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CancellationDetails: Hashable, Sendable, JSON.Coded {
        public var cancellationDate: String?
        public var cancellationNumber: String?
        public var cancelled: Bool?
        public var cancellationMode: PayPal.CancellationDetails.CancellationMode?

        public init(cancellationDate: String? = nil, cancellationNumber: String? = nil, cancelled: Bool? = nil, cancellationMode: PayPal.CancellationDetails.CancellationMode? = nil) {
            self.cancellationDate = cancellationDate
            self.cancellationNumber = cancellationNumber
            self.cancelled = cancelled
            self.cancellationMode = cancellationMode
        }
    }
}

extension PayPal.CancellationDetails.CancellationMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CANCELLED_PAYPAL_BILLING_AGREEMENT": .cancelledPaypalBillingAgreement
            case "WEBSITE": .website
            case "PHONE": .phone
            case "EMAIL": .email
            case "WRITTEN": .written
            case "IN_PERSON": .inPerson
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cancelledPaypalBillingAgreement: "CANCELLED_PAYPAL_BILLING_AGREEMENT"
        case .website: "WEBSITE"
        case .phone: "PHONE"
        case .email: "EMAIL"
        case .written: "WRITTEN"
        case .inPerson: "IN_PERSON"
        case .other(let value): value
        }
    }
}

extension PayPal.CancellationDetails {
    public enum CancellationMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cancelledPaypalBillingAgreement
        case website
        case phone
        case email
        case written
        case inPerson
        case other(String)
    }
}
