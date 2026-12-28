import Coder_Macros
public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VenmoRequest: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var usagePattern: PayPal.VenmoRequest.UsagePattern?
        public var shipping: PayPal.VenmoRequest.Shipping?
        public var permitMultiplePaymentTokens: Bool?
        public var usageType: PayPal.VenmoRequest.UsageType?
        public var customerType: PayPal.VenmoRequest.CustomerType?
        public var experienceContext: PayPal.VenmoRequest.ExperienceContext?

        public init(
            description: String? = nil,
            usagePattern: PayPal.VenmoRequest.UsagePattern? = nil,
            shipping: PayPal.VenmoRequest.Shipping? = nil,
            permitMultiplePaymentTokens: Bool? = nil,
            usageType: PayPal.VenmoRequest.UsageType? = nil,
            customerType: PayPal.VenmoRequest.CustomerType? = nil,
            experienceContext: PayPal.VenmoRequest.ExperienceContext? = nil
        ) {
            self.description = description
            self.usagePattern = usagePattern
            self.shipping = shipping
            self.permitMultiplePaymentTokens = permitMultiplePaymentTokens
            self.usageType = usageType
            self.customerType = customerType
            self.experienceContext = experienceContext
        }
    }
}

extension PayPal.VenmoRequest.UsagePattern {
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

extension PayPal.VenmoRequest.Shipping.TypeValue {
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

extension PayPal.VenmoRequest.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Name: Hashable, Sendable, JSON.Coded {
        public var fullName: String?

        public init(fullName: String? = nil) {
            self.fullName = fullName
        }
    }
}

extension PayPal.VenmoRequest.Shipping {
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

extension PayPal.VenmoRequest.Shipping {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case shipping
        case pickupInPerson
        case pickupInStore
        case pickupFromPerson
        case other(String)
    }
}

extension PayPal.VenmoRequest.Shipping {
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

extension PayPal.VenmoRequest.UsageType {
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

extension PayPal.VenmoRequest.CustomerType {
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

extension PayPal.VenmoRequest.ExperienceContext.ShippingPreference {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GET_FROM_FILE": .getFromFile
            case "NO_SHIPPING": .noShipping
            case "SET_PROVIDED_ADDRESS": .setProvidedAddress
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .getFromFile: "GET_FROM_FILE"
        case .noShipping: "NO_SHIPPING"
        case .setProvidedAddress: "SET_PROVIDED_ADDRESS"
        case .other(let value): value
        }
    }
}

extension PayPal.VenmoRequest.ExperienceContext.VaultInstruction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ON_CREATE_PAYMENT_TOKENS": .onCreatePaymentTokens
            case "ON_PAYER_APPROVAL": .onPayerApproval
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .onCreatePaymentTokens: "ON_CREATE_PAYMENT_TOKENS"
        case .onPayerApproval: "ON_PAYER_APPROVAL"
        case .other(let value): value
        }
    }
}

extension PayPal.VenmoRequest.ExperienceContext {
    public enum ShippingPreference: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case getFromFile
        case noShipping
        case setProvidedAddress
        case other(String)
    }
}

extension PayPal.VenmoRequest.ExperienceContext {
    public enum VaultInstruction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case onCreatePaymentTokens
        case onPayerApproval
        case other(String)
    }
}

extension PayPal.VenmoRequest {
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

extension PayPal.VenmoRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Shipping: Hashable, Sendable, JSON.Coded {
        public var name: PayPal.VenmoRequest.Shipping.Name?
        public var phoneNumber: PayPal.VenmoRequest.Shipping.PhoneNumber?
        public var type: PayPal.VenmoRequest.Shipping.TypeValue?
        public var address: PayPal.VenmoRequest.Shipping.Address?

        public init(
            name: PayPal.VenmoRequest.Shipping.Name? = nil,
            phoneNumber: PayPal.VenmoRequest.Shipping.PhoneNumber? = nil,
            type: PayPal.VenmoRequest.Shipping.TypeValue? = nil,
            address: PayPal.VenmoRequest.Shipping.Address? = nil
        ) {
            self.name = name
            self.phoneNumber = phoneNumber
            self.type = type
            self.address = address
        }
    }
}

extension PayPal.VenmoRequest {
    public enum UsageType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case merchant
        case platform
        case other(String)
    }
}

extension PayPal.VenmoRequest {
    public enum CustomerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case consumer
        case business
        case other(String)
    }
}

extension PayPal.VenmoRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperienceContext: Hashable, Sendable, JSON.Coded {
        public var brandName: String?
        public var shippingPreference: PayPal.VenmoRequest.ExperienceContext.ShippingPreference?
        public var vaultInstruction: PayPal.VenmoRequest.ExperienceContext.VaultInstruction?

        public init(
            brandName: String? = nil,
            shippingPreference: PayPal.VenmoRequest.ExperienceContext.ShippingPreference? = nil,
            vaultInstruction: PayPal.VenmoRequest.ExperienceContext.VaultInstruction? = nil
        ) {
            self.brandName = brandName
            self.shippingPreference = shippingPreference
            self.vaultInstruction = vaultInstruction
        }
    }
}
