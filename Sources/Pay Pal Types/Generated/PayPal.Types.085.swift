import Coder_Macros
public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaypalWalletAttributes: Hashable, Sendable, JSON.Coded {
        public var customer: PayPal.PaypalWalletCustomer?
        public var vault: PayPal.PaypalWalletAttributes.Vault?

        @inline(never)
        public init(customer: PayPal.PaypalWalletCustomer? = nil, vault: PayPal.PaypalWalletAttributes.Vault? = nil) {
            self.customer = customer
            self.vault = vault
        }
    }
}

extension PayPal.PaypalWalletAttributes.Vault.UsagePattern {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "IMMEDIATE": .immediate
            case "DEFERRED": .deferred
            case "RECURRING_PREPAID": .recurringPrepaid
            case "RECURRING_POSTPAID": .recurringPostpaid
            case "THRESHOLD_PREPAID": .thresholdPrepaid
            case "THRESHOLD_POSTPAID": .thresholdPostpaid
            case "SUBSCRIPTION_PREPAID": .subscriptionPrepaid
            case "SUBSCRIPTION_POSTPAID": .subscriptionPostpaid
            case "UNSCHEDULED_PREPAID": .unscheduledPrepaid
            case "UNSCHEDULED_POSTPAID": .unscheduledPostpaid
            case "INSTALLMENT_PREPAID": .installmentPrepaid
            case "INSTALLMENT_POSTPAID": .installmentPostpaid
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
        case .subscriptionPrepaid: "SUBSCRIPTION_PREPAID"
        case .subscriptionPostpaid: "SUBSCRIPTION_POSTPAID"
        case .unscheduledPrepaid: "UNSCHEDULED_PREPAID"
        case .unscheduledPostpaid: "UNSCHEDULED_POSTPAID"
        case .installmentPrepaid: "INSTALLMENT_PREPAID"
        case .installmentPostpaid: "INSTALLMENT_POSTPAID"
        case .other(let value): value
        }
    }
}

extension PayPal.PaypalWalletAttributes.Vault.Shipping.TypeValue {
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

extension PayPal.PaypalWalletAttributes.Vault.Shipping.Address {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressDetails: Hashable, Sendable, JSON.Coded {
        public var streetNumber: String?
        public var streetName: String?
        public var streetType: String?
        public var deliveryService: String?
        public var buildingName: String?
        public var subBuilding: String?

        public init(streetNumber: String? = nil, streetName: String? = nil, streetType: String? = nil, deliveryService: String? = nil, buildingName: String? = nil, subBuilding: String? = nil) {
            self.streetNumber = streetNumber
            self.streetName = streetName
            self.streetType = streetType
            self.deliveryService = deliveryService
            self.buildingName = buildingName
            self.subBuilding = subBuilding
        }
    }
}

extension PayPal.PaypalWalletAttributes.Vault.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Name: Hashable, Sendable, JSON.Coded {
        public var prefix: String?
        public var givenName: String?
        public var surname: String?
        public var middleName: String?
        public var suffix: String?
        public var fullName: String?

        public init(prefix: String? = nil, givenName: String? = nil, surname: String? = nil, middleName: String? = nil, suffix: String? = nil, fullName: String? = nil) {
            self.prefix = prefix
            self.givenName = givenName
            self.surname = surname
            self.middleName = middleName
            self.suffix = suffix
            self.fullName = fullName
        }
    }
}

extension PayPal.PaypalWalletAttributes.Vault.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PhoneNumber: Hashable, Sendable, JSON.Coded {
        public var countryCode: String
        public var nationalNumber: String
        public var extensionNumber: String?

        public init(countryCode: String, nationalNumber: String, extensionNumber: String? = nil) {
            self.countryCode = countryCode
            self.nationalNumber = nationalNumber
            self.extensionNumber = extensionNumber
        }
    }
}

extension PayPal.PaypalWalletAttributes.Vault.Shipping {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case shipping
        case pickupInPerson
        case pickupInStore
        case pickupFromPerson
        case other(String)
    }
}

extension PayPal.PaypalWalletAttributes.Vault.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Address: Hashable, Sendable, JSON.Coded {
        public var countryCode: String
        @Named("address_line_1")
        public var addressLine1: String?
        @Named("address_line_2")
        public var addressLine2: String?
        @Named("address_line_3")
        public var addressLine3: String?
        @Named("admin_area_4")
        public var adminArea4: String?
        @Named("admin_area_3")
        public var adminArea3: String?
        @Named("admin_area_2")
        public var adminArea2: String?
        @Named("admin_area_1")
        public var adminArea1: String?
        public var postalCode: String?
        public var addressDetails: PayPal.PaypalWalletAttributes.Vault.Shipping.Address.AddressDetails?

        public init(
            countryCode: String,
            addressLine1: String? = nil,
            addressLine2: String? = nil,
            addressLine3: String? = nil,
            adminArea4: String? = nil,
            adminArea3: String? = nil,
            adminArea2: String? = nil,
            adminArea1: String? = nil,
            postalCode: String? = nil,
            addressDetails: PayPal.PaypalWalletAttributes.Vault.Shipping.Address.AddressDetails? = nil
        ) {
            self.countryCode = countryCode
            self.addressLine1 = addressLine1
            self.addressLine2 = addressLine2
            self.addressLine3 = addressLine3
            self.adminArea4 = adminArea4
            self.adminArea3 = adminArea3
            self.adminArea2 = adminArea2
            self.adminArea1 = adminArea1
            self.postalCode = postalCode
            self.addressDetails = addressDetails
        }
    }
}

extension PayPal.PaypalWalletAttributes.Vault.UsageType {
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

extension PayPal.PaypalWalletAttributes.Vault.CustomerType {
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

extension PayPal.PaypalWalletAttributes.Vault {
    public enum UsagePattern: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case immediate
        case deferred
        case recurringPrepaid
        case recurringPostpaid
        case thresholdPrepaid
        case thresholdPostpaid
        case subscriptionPrepaid
        case subscriptionPostpaid
        case unscheduledPrepaid
        case unscheduledPostpaid
        case installmentPrepaid
        case installmentPostpaid
        case other(String)
    }
}

extension PayPal.PaypalWalletAttributes.Vault {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Shipping: Hashable, Sendable, JSON.Coded {
        public var name: PayPal.PaypalWalletAttributes.Vault.Shipping.Name?
        public var emailAddress: String?
        public var phoneNumber: PayPal.PaypalWalletAttributes.Vault.Shipping.PhoneNumber?
        public var type: PayPal.PaypalWalletAttributes.Vault.Shipping.TypeValue?
        public var options: [PayPal.ShippingOption]?
        public var address: PayPal.PaypalWalletAttributes.Vault.Shipping.Address?

        public init(
            name: PayPal.PaypalWalletAttributes.Vault.Shipping.Name? = nil,
            emailAddress: String? = nil,
            phoneNumber: PayPal.PaypalWalletAttributes.Vault.Shipping.PhoneNumber? = nil,
            type: PayPal.PaypalWalletAttributes.Vault.Shipping.TypeValue? = nil,
            options: [PayPal.ShippingOption]? = nil,
            address: PayPal.PaypalWalletAttributes.Vault.Shipping.Address? = nil
        ) {
            self.name = name
            self.emailAddress = emailAddress
            self.phoneNumber = phoneNumber
            self.type = type
            self.options = options
            self.address = address
        }
    }
}

extension PayPal.PaypalWalletAttributes.Vault {
    public enum UsageType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case merchant
        case platform
        case other(String)
    }
}

extension PayPal.PaypalWalletAttributes.Vault {
    public enum CustomerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case consumer
        case business
        case other(String)
    }
}

extension PayPal.PaypalWalletAttributes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Vault: Hashable, Sendable, JSON.Coded {
        public var usageType: PayPal.PaypalWalletAttributes.Vault.UsageType
        public var storeInVault: String?
        public var description: String?
        public var usagePattern: PayPal.PaypalWalletAttributes.Vault.UsagePattern?
        public var shipping: PayPal.PaypalWalletAttributes.Vault.Shipping?
        public var customerType: PayPal.PaypalWalletAttributes.Vault.CustomerType?
        public var permitMultiplePaymentTokens: Bool?

        public init(
            usageType: PayPal.PaypalWalletAttributes.Vault.UsageType,
            storeInVault: String? = nil,
            description: String? = nil,
            usagePattern: PayPal.PaypalWalletAttributes.Vault.UsagePattern? = nil,
            shipping: PayPal.PaypalWalletAttributes.Vault.Shipping? = nil,
            customerType: PayPal.PaypalWalletAttributes.Vault.CustomerType? = nil,
            permitMultiplePaymentTokens: Bool? = nil
        ) {
            self.usageType = usageType
            self.storeInVault = storeInVault
            self.description = description
            self.usagePattern = usagePattern
            self.shipping = shipping
            self.customerType = customerType
            self.permitMultiplePaymentTokens = permitMultiplePaymentTokens
        }
    }
}
