public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThirdPartyDetails: Hashable, Sendable, JSON.Coded {
        public var features: [PayPal.ThirdPartyDetails.Features]?
        public var signupMode: String?
        public var organization: String?

        public init(features: [PayPal.ThirdPartyDetails.Features]? = nil, signupMode: String? = nil, organization: String? = nil) {
            self.features = features
            self.signupMode = signupMode
            self.organization = organization
        }
    }
}

extension PayPal.ThirdPartyDetails.Features {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PAYOUTS": .payouts
            case "PAYMENT": .payment
            case "REFUND": .refund
            case "FUTURE_PAYMENT": .futurePayment
            case "DIRECT_PAYMENT": .directPayment
            case "PARTNER_FEE": .partnerFee
            case "DELAY_FUNDS_DISBURSEMENT": .delayFundsDisbursement
            case "READ_SELLER_DISPUTE": .readSellerDispute
            case "UPDATE_SELLER_DISPUTE": .updateSellerDispute
            case "ADVANCED_TRANSACTIONS_SEARCH": .advancedTransactionsSearch
            case "SWEEP_FUNDS_EXTERNAL_SINK": .sweepFundsExternalSink
            case "ACCESS_MERCHANT_INFORMATION": .accessMerchantInformation
            case "TRACKING_SHIPMENT_READWRITE": .trackingShipmentReadwrite
            case "INVOICE_READ_WRITE": .invoiceReadWrite
            case "DISPUTE_READ_BUYER": .disputeReadBuyer
            case "UPDATE_CUSTOMER_DISPUTES": .updateCustomerDisputes
            case "VAULT": .vault
            case "BILLING_AGREEMENT": .billingAgreement
            case "WITHDRAWALS": .withdrawals
            case "LINKED_FINANCIAL_INSTRUMENTS": .linkedFinancialInstruments
            case "USER_PROFILE": .userProfile
            case "TRANSACTION_RISK_DATA": .transactionRiskData
            case "PAYPAL_BALANCE": .paypalBalance
            case "EXCHANGE_CURRENCY": .exchangeCurrency
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .payouts: "PAYOUTS"
        case .payment: "PAYMENT"
        case .refund: "REFUND"
        case .futurePayment: "FUTURE_PAYMENT"
        case .directPayment: "DIRECT_PAYMENT"
        case .partnerFee: "PARTNER_FEE"
        case .delayFundsDisbursement: "DELAY_FUNDS_DISBURSEMENT"
        case .readSellerDispute: "READ_SELLER_DISPUTE"
        case .updateSellerDispute: "UPDATE_SELLER_DISPUTE"
        case .advancedTransactionsSearch: "ADVANCED_TRANSACTIONS_SEARCH"
        case .sweepFundsExternalSink: "SWEEP_FUNDS_EXTERNAL_SINK"
        case .accessMerchantInformation: "ACCESS_MERCHANT_INFORMATION"
        case .trackingShipmentReadwrite: "TRACKING_SHIPMENT_READWRITE"
        case .invoiceReadWrite: "INVOICE_READ_WRITE"
        case .disputeReadBuyer: "DISPUTE_READ_BUYER"
        case .updateCustomerDisputes: "UPDATE_CUSTOMER_DISPUTES"
        case .vault: "VAULT"
        case .billingAgreement: "BILLING_AGREEMENT"
        case .withdrawals: "WITHDRAWALS"
        case .linkedFinancialInstruments: "LINKED_FINANCIAL_INSTRUMENTS"
        case .userProfile: "USER_PROFILE"
        case .transactionRiskData: "TRANSACTION_RISK_DATA"
        case .paypalBalance: "PAYPAL_BALANCE"
        case .exchangeCurrency: "EXCHANGE_CURRENCY"
        case .other(let value): value
        }
    }
}

extension PayPal.ThirdPartyDetails {
    public enum Features: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case payouts
        case payment
        case refund
        case futurePayment
        case directPayment
        case partnerFee
        case delayFundsDisbursement
        case readSellerDispute
        case updateSellerDispute
        case advancedTransactionsSearch
        case sweepFundsExternalSink
        case accessMerchantInformation
        case trackingShipmentReadwrite
        case invoiceReadWrite
        case disputeReadBuyer
        case updateCustomerDisputes
        case vault
        case billingAgreement
        case withdrawals
        case linkedFinancialInstruments
        case userProfile
        case transactionRiskData
        case paypalBalance
        case exchangeCurrency
        case other(String)
    }
}
