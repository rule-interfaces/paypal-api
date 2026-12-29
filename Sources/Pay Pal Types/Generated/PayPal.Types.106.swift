import Coder_Macros
public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultPaypalWalletResponse: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var usagePattern: PayPal.VaultPaypalWalletResponse.UsagePattern?
        public var shipping: PayPal.VaultPaypalWalletResponse.Shipping?
        public var permitMultiplePaymentTokens: Bool?
        public var usageType: PayPal.VaultPaypalWalletResponse.UsageType?
        public var customerType: PayPal.VaultPaypalWalletResponse.CustomerType?
        public var emailAddress: String?
        public var payerId: String?
        public var name: PayPal.VaultPaypalWalletResponse.Name?
        public var phone: PayPal.VaultPhoneWithType?
        public var address: PayPal.VaultPaypalWalletResponse.Address?
        public var accountId: String?
        public var phoneNumber: PayPal.Phone?

        public init(
            description: String? = nil,
            usagePattern: PayPal.VaultPaypalWalletResponse.UsagePattern? = nil,
            shipping: PayPal.VaultPaypalWalletResponse.Shipping? = nil,
            permitMultiplePaymentTokens: Bool? = nil,
            usageType: PayPal.VaultPaypalWalletResponse.UsageType? = nil,
            customerType: PayPal.VaultPaypalWalletResponse.CustomerType? = nil,
            emailAddress: String? = nil,
            payerId: String? = nil,
            name: PayPal.VaultPaypalWalletResponse.Name? = nil,
            phone: PayPal.VaultPhoneWithType? = nil,
            address: PayPal.VaultPaypalWalletResponse.Address? = nil,
            accountId: String? = nil,
            phoneNumber: PayPal.Phone? = nil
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
            self.accountId = accountId
            self.phoneNumber = phoneNumber
        }
    }
}

extension PayPal.VaultPaypalWalletResponse.UsagePattern {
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

extension PayPal.VaultPaypalWalletResponse.Shipping.TypeValue {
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

extension PayPal.VaultPaypalWalletResponse.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Name: Hashable, Sendable, JSON.Coded {
        public var fullName: String?

        public init(fullName: String? = nil) {
            self.fullName = fullName
        }
    }
}

extension PayPal.VaultPaypalWalletResponse.Shipping {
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

extension PayPal.VaultPaypalWalletResponse.Shipping {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case shipping
        case pickupInPerson
        case pickupInStore
        case pickupFromPerson
        case other(String)
    }
}

extension PayPal.VaultPaypalWalletResponse.Shipping {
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

extension PayPal.VaultPaypalWalletResponse.UsageType {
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

extension PayPal.VaultPaypalWalletResponse.CustomerType {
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

extension PayPal.VaultPaypalWalletResponse {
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

extension PayPal.VaultPaypalWalletResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Shipping: Hashable, Sendable, JSON.Coded {
        public var name: PayPal.VaultPaypalWalletResponse.Shipping.Name?
        public var phoneNumber: PayPal.VaultPaypalWalletResponse.Shipping.PhoneNumber?
        public var type: PayPal.VaultPaypalWalletResponse.Shipping.TypeValue?
        public var address: PayPal.VaultPaypalWalletResponse.Shipping.Address?

        public init(
            name: PayPal.VaultPaypalWalletResponse.Shipping.Name? = nil,
            phoneNumber: PayPal.VaultPaypalWalletResponse.Shipping.PhoneNumber? = nil,
            type: PayPal.VaultPaypalWalletResponse.Shipping.TypeValue? = nil,
            address: PayPal.VaultPaypalWalletResponse.Shipping.Address? = nil
        ) {
            self.name = name
            self.phoneNumber = phoneNumber
            self.type = type
            self.address = address
        }
    }
}

extension PayPal.VaultPaypalWalletResponse {
    public enum UsageType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case merchant
        case platform
        case other(String)
    }
}

extension PayPal.VaultPaypalWalletResponse {
    public enum CustomerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case consumer
        case business
        case other(String)
    }
}

extension PayPal.VaultPaypalWalletResponse {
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

extension PayPal.VaultPaypalWalletResponse {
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
