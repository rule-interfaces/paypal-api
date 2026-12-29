import Coder_Macros
public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaypalWalletRequest: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var usagePattern: PayPal.PaypalWalletRequest.UsagePattern?
        public var shipping: PayPal.PaypalWalletRequest.Shipping?
        public var permitMultiplePaymentTokens: Bool?
        public var usageType: PayPal.PaypalWalletRequest.UsageType?
        public var customerType: PayPal.PaypalWalletRequest.CustomerType?
        public var billingPlan: PayPal.Plan?
        public var experienceContext: PayPal.ExperienceContext?

        @inline(never)
        public init(
            description: String? = nil,
            usagePattern: PayPal.PaypalWalletRequest.UsagePattern? = nil,
            shipping: PayPal.PaypalWalletRequest.Shipping? = nil,
            permitMultiplePaymentTokens: Bool? = nil,
            usageType: PayPal.PaypalWalletRequest.UsageType? = nil,
            customerType: PayPal.PaypalWalletRequest.CustomerType? = nil,
            billingPlan: PayPal.Plan? = nil,
            experienceContext: PayPal.ExperienceContext? = nil
        ) {
            self.description = description
            self.usagePattern = usagePattern
            self.shipping = shipping
            self.permitMultiplePaymentTokens = permitMultiplePaymentTokens
            self.usageType = usageType
            self.customerType = customerType
            self.billingPlan = billingPlan
            self.experienceContext = experienceContext
        }
    }
}

extension PayPal.PaypalWalletRequest.UsagePattern {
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

extension PayPal.PaypalWalletRequest.Shipping.TypeValue {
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

extension PayPal.PaypalWalletRequest.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Name: Hashable, Sendable, JSON.Coded {
        public var fullName: String?

        public init(fullName: String? = nil) {
            self.fullName = fullName
        }
    }
}

extension PayPal.PaypalWalletRequest.Shipping {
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

extension PayPal.PaypalWalletRequest.Shipping {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case shipping
        case pickupInPerson
        case pickupInStore
        case pickupFromPerson
        case other(String)
    }
}

extension PayPal.PaypalWalletRequest.Shipping {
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

extension PayPal.PaypalWalletRequest.UsageType {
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

extension PayPal.PaypalWalletRequest.CustomerType {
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

extension PayPal.PaypalWalletRequest {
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

extension PayPal.PaypalWalletRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Shipping: Hashable, Sendable, JSON.Coded {
        public var name: PayPal.PaypalWalletRequest.Shipping.Name?
        public var phoneNumber: PayPal.PaypalWalletRequest.Shipping.PhoneNumber?
        public var type: PayPal.PaypalWalletRequest.Shipping.TypeValue?
        public var address: PayPal.PaypalWalletRequest.Shipping.Address?

        public init(
            name: PayPal.PaypalWalletRequest.Shipping.Name? = nil,
            phoneNumber: PayPal.PaypalWalletRequest.Shipping.PhoneNumber? = nil,
            type: PayPal.PaypalWalletRequest.Shipping.TypeValue? = nil,
            address: PayPal.PaypalWalletRequest.Shipping.Address? = nil
        ) {
            self.name = name
            self.phoneNumber = phoneNumber
            self.type = type
            self.address = address
        }
    }
}

extension PayPal.PaypalWalletRequest {
    public enum UsageType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case merchant
        case platform
        case other(String)
    }
}

extension PayPal.PaypalWalletRequest {
    public enum CustomerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case consumer
        case business
        case other(String)
    }
}
