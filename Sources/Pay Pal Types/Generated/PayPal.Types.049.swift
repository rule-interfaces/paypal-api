public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Subscription: Hashable, Sendable, JSON.Coded {
        public var status: PayPal.Subscription.Status?
        public var statusChangeNote: String?
        public var statusUpdateTime: String?
        public var id: String?
        public var planId: String?
        public var startTime: String?
        public var quantity: String?
        public var shippingAmount: PayPal.Money?
        public var subscriber: PayPal.Subscriber?
        public var billingInfo: PayPal.SubscriptionBillingInfo?
        public var createTime: String?
        public var updateTime: String?
        public var customId: String?
        public var planOverridden: Bool?
        public var plan: PayPal.Subscription.Plan?
        public var links: [PayPal.VaultLinkDescription]?

        @inline(never)
        public init(
            status: PayPal.Subscription.Status? = nil,
            statusChangeNote: String? = nil,
            statusUpdateTime: String? = nil,
            id: String? = nil,
            planId: String? = nil,
            startTime: String? = nil,
            quantity: String? = nil,
            shippingAmount: PayPal.Money? = nil,
            subscriber: PayPal.Subscriber? = nil,
            billingInfo: PayPal.SubscriptionBillingInfo? = nil,
            createTime: String? = nil,
            updateTime: String? = nil,
            customId: String? = nil,
            planOverridden: Bool? = nil,
            plan: PayPal.Subscription.Plan? = nil,
            links: [PayPal.VaultLinkDescription]? = nil
        ) {
            self.status = status
            self.statusChangeNote = statusChangeNote
            self.statusUpdateTime = statusUpdateTime
            self.id = id
            self.planId = planId
            self.startTime = startTime
            self.quantity = quantity
            self.shippingAmount = shippingAmount
            self.subscriber = subscriber
            self.billingInfo = billingInfo
            self.createTime = createTime
            self.updateTime = updateTime
            self.customId = customId
            self.planOverridden = planOverridden
            self.plan = plan
            self.links = links
        }
    }
}

extension PayPal.Subscription.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APPROVAL_PENDING": .approvalPending
            case "APPROVED": .approved
            case "ACTIVE": .active
            case "SUSPENDED": .suspended
            case "CANCELLED": .cancelled
            case "EXPIRED": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approvalPending: "APPROVAL_PENDING"
        case .approved: "APPROVED"
        case .active: "ACTIVE"
        case .suspended: "SUSPENDED"
        case .cancelled: "CANCELLED"
        case .expired: "EXPIRED"
        case .other(let value): value
        }
    }
}

extension PayPal.Subscription {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approvalPending
        case approved
        case active
        case suspended
        case cancelled
        case expired
        case other(String)
    }
}

extension PayPal.Subscription {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Plan: Hashable, Sendable, JSON.Coded {
        public var productId: String?
        public var name: String?
        public var description: String?
        public var billingCycles: [PayPal.SubscriptionBillingCycle]?
        public var paymentPreferences: PayPal.PaymentPreferences?
        public var taxes: PayPal.Taxes?
        public var quantitySupported: Bool?

        public init(
            productId: String? = nil,
            name: String? = nil,
            description: String? = nil,
            billingCycles: [PayPal.SubscriptionBillingCycle]? = nil,
            paymentPreferences: PayPal.PaymentPreferences? = nil,
            taxes: PayPal.Taxes? = nil,
            quantitySupported: Bool? = nil
        ) {
            self.productId = productId
            self.name = name
            self.description = description
            self.billingCycles = billingCycles
            self.paymentPreferences = paymentPreferences
            self.taxes = taxes
            self.quantitySupported = quantitySupported
        }
    }
}
