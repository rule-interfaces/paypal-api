public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaypalWalletStoredCredential: Hashable, Sendable, JSON.Coded {
        public var paymentInitiator: PayPal.PaypalWalletStoredCredential.PaymentInitiator
        public var chargePattern: PayPal.PaypalWalletStoredCredential.ChargePattern?
        public var usagePattern: PayPal.PaypalWalletStoredCredential.UsagePattern?
        public var usage: PayPal.PaypalWalletStoredCredential.Usage?

        public init(
            paymentInitiator: PayPal.PaypalWalletStoredCredential.PaymentInitiator,
            chargePattern: PayPal.PaypalWalletStoredCredential.ChargePattern? = nil,
            usagePattern: PayPal.PaypalWalletStoredCredential.UsagePattern? = nil,
            usage: PayPal.PaypalWalletStoredCredential.Usage? = nil
        ) {
            self.paymentInitiator = paymentInitiator
            self.chargePattern = chargePattern
            self.usagePattern = usagePattern
            self.usage = usage
        }
    }
}

extension PayPal.PaypalWalletStoredCredential.PaymentInitiator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CUSTOMER": .customer
            case "MERCHANT": .merchant
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customer: "CUSTOMER"
        case .merchant: "MERCHANT"
        case .other(let value): value
        }
    }
}

extension PayPal.PaypalWalletStoredCredential.ChargePattern {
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

extension PayPal.PaypalWalletStoredCredential.UsagePattern {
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

extension PayPal.PaypalWalletStoredCredential.Usage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FIRST": .first
            case "SUBSEQUENT": .subsequent
            case "DERIVED": .derived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .first: "FIRST"
        case .subsequent: "SUBSEQUENT"
        case .derived: "DERIVED"
        case .other(let value): value
        }
    }
}

extension PayPal.PaypalWalletStoredCredential {
    public enum PaymentInitiator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customer
        case merchant
        case other(String)
    }
}

extension PayPal.PaypalWalletStoredCredential {
    public enum ChargePattern: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension PayPal.PaypalWalletStoredCredential {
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

extension PayPal.PaypalWalletStoredCredential {
    public enum Usage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case first
        case subsequent
        case derived
        case other(String)
    }
}
