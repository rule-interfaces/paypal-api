public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Order: Hashable, Sendable, JSON.Coded {
        public var createTime: String?
        public var updateTime: String?
        public var id: String?
        public var paymentSource: PayPal.Indirect<PayPal.PaymentSourceResponse>?
        public var intent: PayPal.Order.Intent?
        public var payer: PayPal.Payer?
        public var purchaseUnits: [PayPal.PurchaseUnit]?
        public var status: PayPal.Order.Status?
        public var links: [PayPal.RequestLink]?

        @inline(never)
        public init(
            createTime: String? = nil,
            updateTime: String? = nil,
            id: String? = nil,
            paymentSource: PayPal.Indirect<PayPal.PaymentSourceResponse>? = nil,
            intent: PayPal.Order.Intent? = nil,
            payer: PayPal.Payer? = nil,
            purchaseUnits: [PayPal.PurchaseUnit]? = nil,
            status: PayPal.Order.Status? = nil,
            links: [PayPal.RequestLink]? = nil
        ) {
            self.createTime = createTime
            self.updateTime = updateTime
            self.id = id
            self.paymentSource = paymentSource
            self.intent = intent
            self.payer = payer
            self.purchaseUnits = purchaseUnits
            self.status = status
            self.links = links
        }
    }
}

extension PayPal.Order.Intent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CAPTURE": .capture
            case "AUTHORIZE": .authorize
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .capture: "CAPTURE"
        case .authorize: "AUTHORIZE"
        case .other(let value): value
        }
    }
}

extension PayPal.Order.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CREATED": .created
            case "SAVED": .saved
            case "APPROVED": .approved
            case "VOIDED": .voided
            case "COMPLETED": .completed
            case "PAYER_ACTION_REQUIRED": .payerActionRequired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .created: "CREATED"
        case .saved: "SAVED"
        case .approved: "APPROVED"
        case .voided: "VOIDED"
        case .completed: "COMPLETED"
        case .payerActionRequired: "PAYER_ACTION_REQUIRED"
        case .other(let value): value
        }
    }
}

extension PayPal.Order {
    public enum Intent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case capture
        case authorize
        case other(String)
    }
}

extension PayPal.Order {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case saved
        case approved
        case voided
        case completed
        case payerActionRequired
        case other(String)
    }
}
