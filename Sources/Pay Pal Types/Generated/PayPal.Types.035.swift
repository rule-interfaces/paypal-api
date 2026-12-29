public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Operation: Hashable, Sendable, JSON.Coded {
        public var operation: PayPal.Operation.OperationValue
        public var apiIntegrationPreference: PayPal.IntegrationDetails?
        public var offlineOnboardingPreference: JSON?
        public var billingAgreement: PayPal.BillingAgreement?

        public init(
            operation: PayPal.Operation.OperationValue,
            apiIntegrationPreference: PayPal.IntegrationDetails? = nil,
            offlineOnboardingPreference: JSON? = nil,
            billingAgreement: PayPal.BillingAgreement? = nil
        ) {
            self.operation = operation
            self.apiIntegrationPreference = apiIntegrationPreference
            self.offlineOnboardingPreference = offlineOnboardingPreference
            self.billingAgreement = billingAgreement
        }
    }
}

extension PayPal.Operation.OperationValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "API_INTEGRATION": .apiIntegration
            case "BANK_ADDITION": .bankAddition
            case "BILLING_AGREEMENT": .billingAgreement
            case "CONTEXTUAL_MARKETING_CONSENT": .contextualMarketingConsent
            case "OFFLINE_ONBOARDING": .offlineOnboarding
            case "SALESFORCE_REFERRAL": .salesforceReferral
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .apiIntegration: "API_INTEGRATION"
        case .bankAddition: "BANK_ADDITION"
        case .billingAgreement: "BILLING_AGREEMENT"
        case .contextualMarketingConsent: "CONTEXTUAL_MARKETING_CONSENT"
        case .offlineOnboarding: "OFFLINE_ONBOARDING"
        case .salesforceReferral: "SALESFORCE_REFERRAL"
        case .other(let value): value
        }
    }
}

extension PayPal.Operation {
    public enum OperationValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case apiIntegration
        case bankAddition
        case billingAgreement
        case contextualMarketingConsent
        case offlineOnboarding
        case salesforceReferral
        case other(String)
    }
}
