public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionReviseResponse: Hashable, Sendable, JSON.Coded {
        public var planId: String?
        public var quantity: String?
        public var shippingAmount: PayPal.Money?
        public var shippingAddress: PayPal.SubscriptionShippingDetail?
        public var plan: PayPal.PlanOverride?
        public var planOverridden: Bool?
        public var links: [PayPal.VaultLinkDescription]?

        public init(
            planId: String? = nil,
            quantity: String? = nil,
            shippingAmount: PayPal.Money? = nil,
            shippingAddress: PayPal.SubscriptionShippingDetail? = nil,
            plan: PayPal.PlanOverride? = nil,
            planOverridden: Bool? = nil,
            links: [PayPal.VaultLinkDescription]? = nil
        ) {
            self.planId = planId
            self.quantity = quantity
            self.shippingAmount = shippingAmount
            self.shippingAddress = shippingAddress
            self.plan = plan
            self.planOverridden = planOverridden
            self.links = links
        }
    }
}
