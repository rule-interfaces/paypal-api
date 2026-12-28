public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionShippingOption: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var label: String
        public var selected: Bool
        public var type: PayPal.SubscriptionShippingOption.TypeValue?
        public var amount: PayPal.Money?

        public init(id: String, label: String, selected: Bool, type: PayPal.SubscriptionShippingOption.TypeValue? = nil, amount: PayPal.Money? = nil) {
            self.id = id
            self.label = label
            self.selected = selected
            self.type = type
            self.amount = amount
        }
    }
}

extension PayPal.SubscriptionShippingOption.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SHIPPING": .shipping
            case "PICKUP": .pickup
            case "PICKUP_IN_STORE": .pickupInStore
            case "PICKUP_FROM_PERSON": .pickupFromPerson
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .shipping: "SHIPPING"
        case .pickup: "PICKUP"
        case .pickupInStore: "PICKUP_IN_STORE"
        case .pickupFromPerson: "PICKUP_FROM_PERSON"
        case .other(let value): value
        }
    }
}

extension PayPal.SubscriptionShippingOption {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case shipping
        case pickup
        case pickupInStore
        case pickupFromPerson
        case other(String)
    }
}
