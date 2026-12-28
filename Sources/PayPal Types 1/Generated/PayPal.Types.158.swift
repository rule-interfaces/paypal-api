public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultVenmoWalletBase: Hashable, Sendable, JSON.Coded {
        public let storeInVault: PayPal.VaultVenmoWalletBase.StoreInVault
        public var usageType: PayPal.VaultVenmoWalletBase.UsageType
        public var description: String?
        public var usagePattern: PayPal.VaultVenmoWalletBase.UsagePattern?
        public var customerType: PayPal.VaultVenmoWalletBase.CustomerType?
        public var permitMultiplePaymentTokens: Bool?

        public init(
            usageType: PayPal.VaultVenmoWalletBase.UsageType,
            description: String? = nil,
            usagePattern: PayPal.VaultVenmoWalletBase.UsagePattern? = nil,
            customerType: PayPal.VaultVenmoWalletBase.CustomerType? = nil,
            permitMultiplePaymentTokens: Bool? = nil
        ) {
            self.usageType = usageType
            self.description = description
            self.usagePattern = usagePattern
            self.customerType = customerType
            self.permitMultiplePaymentTokens = permitMultiplePaymentTokens
            self.storeInVault = .onSuccess
        }

        private init(
            storeInVault: PayPal.VaultVenmoWalletBase.StoreInVault,
            usageType: PayPal.VaultVenmoWalletBase.UsageType,
            description: String?,
            usagePattern: PayPal.VaultVenmoWalletBase.UsagePattern?,
            customerType: PayPal.VaultVenmoWalletBase.CustomerType?,
            permitMultiplePaymentTokens: Bool?
        ) {
            self.storeInVault = storeInVault
            self.usageType = usageType
            self.description = description
            self.usagePattern = usagePattern
            self.customerType = customerType
            self.permitMultiplePaymentTokens = permitMultiplePaymentTokens
        }
    }
}

extension PayPal.VaultVenmoWalletBase.StoreInVault {
    public var description: String { rawValue }
}

extension PayPal.VaultVenmoWalletBase.UsagePattern {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "IMMEDIATE": .immediate
            case "DEFERRED": .deferred
            case "RECURRING_PREPAID": .recurringPrepaid
            case "RECURRING_POSTPAID": .recurringPostpaid
            case "THRESHOLD_PREPAID": .thresholdPrepaid
            case "THRESHOLD_POSTPAID": .thresholdPostpaid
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
        case .other(let value): value
        }
    }
}

extension PayPal.VaultVenmoWalletBase.UsageType {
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

extension PayPal.VaultVenmoWalletBase.CustomerType {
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

extension PayPal.VaultVenmoWalletBase {
    public enum StoreInVault: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case onSuccess = "ON_SUCCESS"
    }
}

extension PayPal.VaultVenmoWalletBase {
    public enum UsagePattern: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case immediate
        case deferred
        case recurringPrepaid
        case recurringPostpaid
        case thresholdPrepaid
        case thresholdPostpaid
        case other(String)
    }
}

extension PayPal.VaultVenmoWalletBase {
    public enum UsageType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case merchant
        case platform
        case other(String)
    }
}

extension PayPal.VaultVenmoWalletBase {
    public enum CustomerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case consumer
        case business
        case other(String)
    }
}
