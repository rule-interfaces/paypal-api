public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionPlan: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var productId: String?
        public var name: String?
        public var status: PayPal.SubscriptionPlan.Status?
        public var description: String?
        public var billingCycles: [PayPal.SubscriptionBillingCycle]?
        public var paymentPreferences: PayPal.PaymentPreferences?
        public var taxes: PayPal.Taxes?
        public var quantitySupported: Bool?
        public var createTime: String?
        public var updateTime: String?
        public var links: [PayPal.VaultLinkDescription]?

        public init(
            id: String? = nil,
            productId: String? = nil,
            name: String? = nil,
            status: PayPal.SubscriptionPlan.Status? = nil,
            description: String? = nil,
            billingCycles: [PayPal.SubscriptionBillingCycle]? = nil,
            paymentPreferences: PayPal.PaymentPreferences? = nil,
            taxes: PayPal.Taxes? = nil,
            quantitySupported: Bool? = nil,
            createTime: String? = nil,
            updateTime: String? = nil,
            links: [PayPal.VaultLinkDescription]? = nil
        ) {
            self.id = id
            self.productId = productId
            self.name = name
            self.status = status
            self.description = description
            self.billingCycles = billingCycles
            self.paymentPreferences = paymentPreferences
            self.taxes = taxes
            self.quantitySupported = quantitySupported
            self.createTime = createTime
            self.updateTime = updateTime
            self.links = links
        }
    }
}

extension PayPal.SubscriptionPlan.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CREATED": .created
            case "INACTIVE": .inactive
            case "ACTIVE": .active
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .created: "CREATED"
        case .inactive: "INACTIVE"
        case .active: "ACTIVE"
        case .other(let value): value
        }
    }
}

extension PayPal.SubscriptionPlan {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case inactive
        case active
        case other(String)
    }
}
