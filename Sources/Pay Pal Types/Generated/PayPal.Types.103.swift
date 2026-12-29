public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReferralData: Hashable, Sendable, JSON.Coded {
        public var operations: [PayPal.Operation]
        public var legalConsents: [PayPal.LegalConsent]
        public var individualOwners: [PayPal.IndividualOwner]?
        public var businessEntity: PayPal.BusinessEntity?
        public var email: String?
        public var preferredLanguageCode: String?
        public var trackingId: String?
        public var partnerConfigOverride: PayPal.PartnerConfigOverride?
        public var financialInstruments: PayPal.FinancialInstruments?
        public var products: [String]?
        public var capabilities: [PayPal.ReferralData.Capabilities]?
        public var outsideProcessDependencies: [JSON]?
        public var payoutAttributes: PayPal.PayoutAttributes?
        public var legalCountryCode: String?

        @inline(never)
        public init(
            operations: [PayPal.Operation],
            legalConsents: [PayPal.LegalConsent],
            individualOwners: [PayPal.IndividualOwner]? = nil,
            businessEntity: PayPal.BusinessEntity? = nil,
            email: String? = nil,
            preferredLanguageCode: String? = nil,
            trackingId: String? = nil,
            partnerConfigOverride: PayPal.PartnerConfigOverride? = nil,
            financialInstruments: PayPal.FinancialInstruments? = nil,
            products: [String]? = nil,
            capabilities: [PayPal.ReferralData.Capabilities]? = nil,
            outsideProcessDependencies: [JSON]? = nil,
            payoutAttributes: PayPal.PayoutAttributes? = nil,
            legalCountryCode: String? = nil
        ) {
            self.operations = operations
            self.legalConsents = legalConsents
            self.individualOwners = individualOwners
            self.businessEntity = businessEntity
            self.email = email
            self.preferredLanguageCode = preferredLanguageCode
            self.trackingId = trackingId
            self.partnerConfigOverride = partnerConfigOverride
            self.financialInstruments = financialInstruments
            self.products = products
            self.capabilities = capabilities
            self.outsideProcessDependencies = outsideProcessDependencies
            self.payoutAttributes = payoutAttributes
            self.legalCountryCode = legalCountryCode
        }
    }
}

extension PayPal.ReferralData.Capabilities {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PAYPAL_WALLET_VAULTING_ADVANCED": .paypalWalletVaultingAdvanced
            case "PAY_UPON_INVOICE": .payUponInvoice
            case "APPLE_PAY": .applePay
            case "GOOGLE_PAY": .googlePay
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .paypalWalletVaultingAdvanced: "PAYPAL_WALLET_VAULTING_ADVANCED"
        case .payUponInvoice: "PAY_UPON_INVOICE"
        case .applePay: "APPLE_PAY"
        case .googlePay: "GOOGLE_PAY"
        case .other(let value): value
        }
    }
}

extension PayPal.ReferralData {
    public enum Capabilities: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case paypalWalletVaultingAdvanced
        case payUponInvoice
        case applePay
        case googlePay
        case other(String)
    }
}
