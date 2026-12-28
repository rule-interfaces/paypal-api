public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReturnDetails: Hashable, Sendable, JSON.Coded {
        public var returnTime: String?
        public var mode: PayPal.ReturnDetails.Mode?
        public var receipt: Bool?
        public var returnConfirmationNumber: String?
        public var returned: Bool?

        public init(returnTime: String? = nil, mode: PayPal.ReturnDetails.Mode? = nil, receipt: Bool? = nil, returnConfirmationNumber: String? = nil, returned: Bool? = nil) {
            self.returnTime = returnTime
            self.mode = mode
            self.receipt = receipt
            self.returnConfirmationNumber = returnConfirmationNumber
            self.returned = returned
        }
    }
}

extension PayPal.ReturnDetails.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SHIPPED": .shipped
            case "IN_PERSON": .inPerson
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .shipped: "SHIPPED"
        case .inPerson: "IN_PERSON"
        case .other(let value): value
        }
    }
}

extension PayPal.ReturnDetails {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case shipped
        case inPerson
        case other(String)
    }
}
