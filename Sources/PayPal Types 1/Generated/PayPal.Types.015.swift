public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FindEligibleMethodsRequestPreferences: Hashable, Sendable, JSON.Coded {
        public var paymentFlow: PayPal.FindEligibleMethodsRequestPreferences.PaymentFlow?
        public var includeAccountDetails: Bool?
        public var includeVaultTokens: Bool?
        public var paymentSourceConstraint: PayPal.FindEligibleMethodsRequestPreferences.PaymentSourceConstraint?

        public init(
            paymentFlow: PayPal.FindEligibleMethodsRequestPreferences.PaymentFlow? = nil,
            includeAccountDetails: Bool? = nil,
            includeVaultTokens: Bool? = nil,
            paymentSourceConstraint: PayPal.FindEligibleMethodsRequestPreferences.PaymentSourceConstraint? = nil
        ) {
            self.paymentFlow = paymentFlow
            self.includeAccountDetails = includeAccountDetails
            self.includeVaultTokens = includeVaultTokens
            self.paymentSourceConstraint = paymentSourceConstraint
        }
    }
}

extension PayPal.FindEligibleMethodsRequestPreferences.PaymentFlow {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ONE_TIME_PAYMENT": .oneTimePayment
            case "RECURRING_PAYMENT": .recurringPayment
            case "VAULT_WITH_PAYMENT": .vaultWithPayment
            case "VAULT_WITHOUT_PAYMENT": .vaultWithoutPayment
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oneTimePayment: "ONE_TIME_PAYMENT"
        case .recurringPayment: "RECURRING_PAYMENT"
        case .vaultWithPayment: "VAULT_WITH_PAYMENT"
        case .vaultWithoutPayment: "VAULT_WITHOUT_PAYMENT"
        case .other(let value): value
        }
    }
}

extension PayPal.FindEligibleMethodsRequestPreferences.PaymentSourceConstraint.ConstraintType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INCLUDE": .include
            case "EXCLUDE": .exclude
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .include: "INCLUDE"
        case .exclude: "EXCLUDE"
        case .other(let value): value
        }
    }
}

extension PayPal.FindEligibleMethodsRequestPreferences.PaymentSourceConstraint.PaymentSources {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PAYPAL": .paypal
            case "VENMO": .venmo
            case "PAYPAL_CREDIT": .paypalCredit
            case "PAYPAL_PAY_LATER": .paypalPayLater
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .paypal: "PAYPAL"
        case .venmo: "VENMO"
        case .paypalCredit: "PAYPAL_CREDIT"
        case .paypalPayLater: "PAYPAL_PAY_LATER"
        case .other(let value): value
        }
    }
}

extension PayPal.FindEligibleMethodsRequestPreferences.PaymentSourceConstraint {
    public enum ConstraintType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case include
        case exclude
        case other(String)
    }
}

extension PayPal.FindEligibleMethodsRequestPreferences.PaymentSourceConstraint {
    public enum PaymentSources: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case paypal
        case venmo
        case paypalCredit
        case paypalPayLater
        case other(String)
    }
}

extension PayPal.FindEligibleMethodsRequestPreferences {
    public enum PaymentFlow: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oneTimePayment
        case recurringPayment
        case vaultWithPayment
        case vaultWithoutPayment
        case other(String)
    }
}

extension PayPal.FindEligibleMethodsRequestPreferences {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentSourceConstraint: Hashable, Sendable, JSON.Coded {
        public var constraintType: PayPal.FindEligibleMethodsRequestPreferences.PaymentSourceConstraint.ConstraintType
        public var paymentSources: [PayPal.FindEligibleMethodsRequestPreferences.PaymentSourceConstraint.PaymentSources]

        public init(
            constraintType: PayPal.FindEligibleMethodsRequestPreferences.PaymentSourceConstraint.ConstraintType,
            paymentSources: [PayPal.FindEligibleMethodsRequestPreferences.PaymentSourceConstraint.PaymentSources]
        ) {
            self.constraintType = constraintType
            self.paymentSources = paymentSources
        }
    }
}
