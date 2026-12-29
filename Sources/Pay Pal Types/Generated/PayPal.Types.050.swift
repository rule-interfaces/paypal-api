import Coder_Macros
public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionShippingDetail: Hashable, Sendable, JSON.Coded {
        public var name: PayPal.SubscriptionShippingDetail.Name?
        public var type: PayPal.SubscriptionShippingDetail.TypeValue?
        public var options: [PayPal.SubscriptionShippingOption]?
        public var address: PayPal.SubscriptionShippingDetail.Address?

        public init(
            name: PayPal.SubscriptionShippingDetail.Name? = nil,
            type: PayPal.SubscriptionShippingDetail.TypeValue? = nil,
            options: [PayPal.SubscriptionShippingOption]? = nil,
            address: PayPal.SubscriptionShippingDetail.Address? = nil
        ) {
            self.name = name
            self.type = type
            self.options = options
            self.address = address
        }
    }
}

extension PayPal.SubscriptionShippingDetail.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SHIPPING": .shipping
            case "PICKUP_IN_PERSON": .pickupInPerson
            case "PICKUP_IN_STORE": .pickupInStore
            case "PICKUP_FROM_PERSON": .pickupFromPerson
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .shipping: "SHIPPING"
        case .pickupInPerson: "PICKUP_IN_PERSON"
        case .pickupInStore: "PICKUP_IN_STORE"
        case .pickupFromPerson: "PICKUP_FROM_PERSON"
        case .other(let value): value
        }
    }
}

extension PayPal.SubscriptionShippingDetail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Name: Hashable, Sendable, JSON.Coded {
        public var fullName: String?

        public init(fullName: String? = nil) {
            self.fullName = fullName
        }
    }
}

extension PayPal.SubscriptionShippingDetail {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case shipping
        case pickupInPerson
        case pickupInStore
        case pickupFromPerson
        case other(String)
    }
}

extension PayPal.SubscriptionShippingDetail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Address: Hashable, Sendable, JSON.Coded {
        public var countryCode: String
        @Named("address_line_1")
        public var addressLine1: String?
        @Named("address_line_2")
        public var addressLine2: String?
        @Named("admin_area_2")
        public var adminArea2: String?
        @Named("admin_area_1")
        public var adminArea1: String?
        public var postalCode: String?

        public init(countryCode: String, addressLine1: String? = nil, addressLine2: String? = nil, adminArea2: String? = nil, adminArea1: String? = nil, postalCode: String? = nil) {
            self.countryCode = countryCode
            self.addressLine1 = addressLine1
            self.addressLine2 = addressLine2
            self.adminArea2 = adminArea2
            self.adminArea1 = adminArea1
            self.postalCode = postalCode
        }
    }
}
