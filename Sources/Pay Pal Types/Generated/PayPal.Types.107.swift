import Coder_Macros
public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VenmoResponse: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var usagePattern: PayPal.VenmoResponse.UsagePattern?
        public var shipping: PayPal.VenmoResponse.Shipping?
        public var permitMultiplePaymentTokens: Bool?
        public var usageType: PayPal.VenmoResponse.UsageType?
        public var customerType: PayPal.VenmoResponse.CustomerType?
        public var emailAddress: String?
        public var payerId: String?
        public var name: PayPal.VenmoResponse.Name?
        public var phone: PayPal.VaultPhoneWithType?
        public var address: PayPal.VenmoResponse.Address?
        public var userName: String?

        public init(
            description: String? = nil,
            usagePattern: PayPal.VenmoResponse.UsagePattern? = nil,
            shipping: PayPal.VenmoResponse.Shipping? = nil,
            permitMultiplePaymentTokens: Bool? = nil,
            usageType: PayPal.VenmoResponse.UsageType? = nil,
            customerType: PayPal.VenmoResponse.CustomerType? = nil,
            emailAddress: String? = nil,
            payerId: String? = nil,
            name: PayPal.VenmoResponse.Name? = nil,
            phone: PayPal.VaultPhoneWithType? = nil,
            address: PayPal.VenmoResponse.Address? = nil,
            userName: String? = nil
        ) {
            self.description = description
            self.usagePattern = usagePattern
            self.shipping = shipping
            self.permitMultiplePaymentTokens = permitMultiplePaymentTokens
            self.usageType = usageType
            self.customerType = customerType
            self.emailAddress = emailAddress
            self.payerId = payerId
            self.name = name
            self.phone = phone
            self.address = address
            self.userName = userName
        }
    }
}

extension PayPal.VenmoResponse.UsagePattern {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "IMMEDIATE": .immediate
            case "DEFERRED": .deferred
            case "RECURRING_PREPAID": .recurringPrepaid
            case "RECURRING_POSTPAID": .recurringPostpaid
            case "THRESHOLD_PREPAID": .thresholdPrepaid
            case "THRESHOLD_POSTPAID": .thresholdPostpaid
            case "UNSCHEDULED_POSTPAID": .unscheduledPostpaid
            case "UNSCHEDULED_PREPAID": .unscheduledPrepaid
            case "SUBSCRIPTION_PREPAID": .subscriptionPrepaid
            case "SUBSCRIPTION_POSTPAID": .subscriptionPostpaid
            case "INSTALLMENT_POSTPAID": .installmentPostpaid
            case "INSTALLMENT_PREPAID": .installmentPrepaid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .immediate: "IMMEDIATE"
        case .deferred: "DEFERRED"
        case .recurringPrepaid: "RECURRING_PREPAID"
        case .recurringPostpaid: "RECURRING_POSTPAID"
        case .thresholdPrepaid: "THRESHOLD_PREPAID"
        case .thresholdPostpaid: "THRESHOLD_POSTPAID"
        case .unscheduledPostpaid: "UNSCHEDULED_POSTPAID"
        case .unscheduledPrepaid: "UNSCHEDULED_PREPAID"
        case .subscriptionPrepaid: "SUBSCRIPTION_PREPAID"
        case .subscriptionPostpaid: "SUBSCRIPTION_POSTPAID"
        case .installmentPostpaid: "INSTALLMENT_POSTPAID"
        case .installmentPrepaid: "INSTALLMENT_PREPAID"
        case .other(let value): value
        }
    }
}

extension PayPal.VenmoResponse.Shipping.TypeValue {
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

extension PayPal.VenmoResponse.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Name: Hashable, Sendable, JSON.Coded {
        public var fullName: String?

        public init(fullName: String? = nil) {
            self.fullName = fullName
        }
    }
}

extension PayPal.VenmoResponse.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PhoneNumber: Hashable, Sendable, JSON.Coded {
        public var countryCode: String
        public var nationalNumber: String

        public init(countryCode: String, nationalNumber: String) {
            self.countryCode = countryCode
            self.nationalNumber = nationalNumber
        }
    }
}

extension PayPal.VenmoResponse.Shipping {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case shipping
        case pickupInPerson
        case pickupInStore
        case pickupFromPerson
        case other(String)
    }
}

extension PayPal.VenmoResponse.Shipping {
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

extension PayPal.VenmoResponse.UsageType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MERCHANT": .merchant
            case "PLATFORM": .platform
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .merchant: "MERCHANT"
        case .platform: "PLATFORM"
        case .other(let value): value
        }
    }
}

extension PayPal.VenmoResponse.CustomerType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CONSUMER": .consumer
            case "BUSINESS": .business
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .consumer: "CONSUMER"
        case .business: "BUSINESS"
        case .other(let value): value
        }
    }
}

extension PayPal.VenmoResponse {
    public enum UsagePattern: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case immediate
        case deferred
        case recurringPrepaid
        case recurringPostpaid
        case thresholdPrepaid
        case thresholdPostpaid
        case unscheduledPostpaid
        case unscheduledPrepaid
        case subscriptionPrepaid
        case subscriptionPostpaid
        case installmentPostpaid
        case installmentPrepaid
        case other(String)
    }
}

extension PayPal.VenmoResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Shipping: Hashable, Sendable, JSON.Coded {
        public var name: PayPal.VenmoResponse.Shipping.Name?
        public var phoneNumber: PayPal.VenmoResponse.Shipping.PhoneNumber?
        public var type: PayPal.VenmoResponse.Shipping.TypeValue?
        public var address: PayPal.VenmoResponse.Shipping.Address?

        public init(
            name: PayPal.VenmoResponse.Shipping.Name? = nil,
            phoneNumber: PayPal.VenmoResponse.Shipping.PhoneNumber? = nil,
            type: PayPal.VenmoResponse.Shipping.TypeValue? = nil,
            address: PayPal.VenmoResponse.Shipping.Address? = nil
        ) {
            self.name = name
            self.phoneNumber = phoneNumber
            self.type = type
            self.address = address
        }
    }
}

extension PayPal.VenmoResponse {
    public enum UsageType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case merchant
        case platform
        case other(String)
    }
}

extension PayPal.VenmoResponse {
    public enum CustomerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case consumer
        case business
        case other(String)
    }
}

extension PayPal.VenmoResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Name: Hashable, Sendable, JSON.Coded {
        public var givenName: String?
        public var surname: String?

        public init(givenName: String? = nil, surname: String? = nil) {
            self.givenName = givenName
            self.surname = surname
        }
    }
}

extension PayPal.VenmoResponse {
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
