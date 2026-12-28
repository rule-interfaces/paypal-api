public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportingTransactionInfo: Hashable, Sendable, JSON.Coded {
        public var paypalAccountId: String?
        public var transactionId: String?
        public var paypalReferenceId: String?
        public var paypalReferenceIdType: PayPal.ReportingTransactionInfo.PaypalReferenceIdType?
        public var transactionEventCode: String?
        public var transactionInitiationDate: String?
        public var transactionUpdatedDate: String?
        public var transactionAmount: PayPal.Money?
        public var feeAmount: PayPal.Money?
        public var discountAmount: PayPal.Money?
        public var insuranceAmount: PayPal.Money?
        public var salesTaxAmount: PayPal.Money?
        public var shippingAmount: PayPal.Money?
        public var shippingDiscountAmount: PayPal.Money?
        public var shippingTaxAmount: PayPal.Money?
        public var otherAmount: PayPal.Money?
        public var tipAmount: PayPal.Money?
        public var transactionStatus: String?
        public var transactionSubject: String?
        public var transactionNote: String?
        public var paymentTrackingId: String?
        public var bankReferenceId: String?
        public var endingBalance: PayPal.Money?
        public var availableBalance: PayPal.Money?
        public var invoiceId: String?
        public var customField: String?
        public var protectionEligibility: String?
        public var creditTerm: String?
        public var creditTransactionalFee: PayPal.Money?
        public var creditPromotionalFee: PayPal.Money?
        public var annualPercentageRate: String?
        public var paymentMethodType: String?
        public var instrumentType: String?
        public var instrumentSubType: String?

        @inline(never)
        public init(
            paypalAccountId: String? = nil,
            transactionId: String? = nil,
            paypalReferenceId: String? = nil,
            paypalReferenceIdType: PayPal.ReportingTransactionInfo.PaypalReferenceIdType? = nil,
            transactionEventCode: String? = nil,
            transactionInitiationDate: String? = nil,
            transactionUpdatedDate: String? = nil,
            transactionAmount: PayPal.Money? = nil,
            feeAmount: PayPal.Money? = nil,
            discountAmount: PayPal.Money? = nil,
            insuranceAmount: PayPal.Money? = nil,
            salesTaxAmount: PayPal.Money? = nil,
            shippingAmount: PayPal.Money? = nil,
            shippingDiscountAmount: PayPal.Money? = nil,
            shippingTaxAmount: PayPal.Money? = nil,
            otherAmount: PayPal.Money? = nil,
            tipAmount: PayPal.Money? = nil,
            transactionStatus: String? = nil,
            transactionSubject: String? = nil,
            transactionNote: String? = nil,
            paymentTrackingId: String? = nil,
            bankReferenceId: String? = nil,
            endingBalance: PayPal.Money? = nil,
            availableBalance: PayPal.Money? = nil,
            invoiceId: String? = nil,
            customField: String? = nil,
            protectionEligibility: String? = nil,
            creditTerm: String? = nil,
            creditTransactionalFee: PayPal.Money? = nil,
            creditPromotionalFee: PayPal.Money? = nil,
            annualPercentageRate: String? = nil,
            paymentMethodType: String? = nil,
            instrumentType: String? = nil,
            instrumentSubType: String? = nil
        ) {
            self.paypalAccountId = paypalAccountId
            self.transactionId = transactionId
            self.paypalReferenceId = paypalReferenceId
            self.paypalReferenceIdType = paypalReferenceIdType
            self.transactionEventCode = transactionEventCode
            self.transactionInitiationDate = transactionInitiationDate
            self.transactionUpdatedDate = transactionUpdatedDate
            self.transactionAmount = transactionAmount
            self.feeAmount = feeAmount
            self.discountAmount = discountAmount
            self.insuranceAmount = insuranceAmount
            self.salesTaxAmount = salesTaxAmount
            self.shippingAmount = shippingAmount
            self.shippingDiscountAmount = shippingDiscountAmount
            self.shippingTaxAmount = shippingTaxAmount
            self.otherAmount = otherAmount
            self.tipAmount = tipAmount
            self.transactionStatus = transactionStatus
            self.transactionSubject = transactionSubject
            self.transactionNote = transactionNote
            self.paymentTrackingId = paymentTrackingId
            self.bankReferenceId = bankReferenceId
            self.endingBalance = endingBalance
            self.availableBalance = availableBalance
            self.invoiceId = invoiceId
            self.customField = customField
            self.protectionEligibility = protectionEligibility
            self.creditTerm = creditTerm
            self.creditTransactionalFee = creditTransactionalFee
            self.creditPromotionalFee = creditPromotionalFee
            self.annualPercentageRate = annualPercentageRate
            self.paymentMethodType = paymentMethodType
            self.instrumentType = instrumentType
            self.instrumentSubType = instrumentSubType
        }
    }
}

extension PayPal.ReportingTransactionInfo.PaypalReferenceIdType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ODR": .odr
            case "TXN": .txn
            case "SUB": .sub
            case "PAP": .pap
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .odr: "ODR"
        case .txn: "TXN"
        case .sub: "SUB"
        case .pap: "PAP"
        case .other(let value): value
        }
    }
}

extension PayPal.ReportingTransactionInfo {
    public enum PaypalReferenceIdType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case odr
        case txn
        case sub
        case pap
        case other(String)
    }
}
