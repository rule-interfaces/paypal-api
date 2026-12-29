public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Evidence: Hashable, Sendable, JSON.Coded {
        public var evidenceType: PayPal.Evidence.EvidenceType?
        public var evidenceInfo: PayPal.EvidenceInfo?
        public var documents: [PayPal.Document]?
        public var notes: String?
        public var source: PayPal.Evidence.Source?
        public var date: String?
        public var itemId: String?
        public var itemType: PayPal.Evidence.ItemType?
        public var actionInfo: PayPal.ActionInfo?
        public var disputeLifeCycleStage: PayPal.Evidence.DisputeLifeCycleStage?

        public init(
            evidenceType: PayPal.Evidence.EvidenceType? = nil,
            evidenceInfo: PayPal.EvidenceInfo? = nil,
            documents: [PayPal.Document]? = nil,
            notes: String? = nil,
            source: PayPal.Evidence.Source? = nil,
            date: String? = nil,
            itemId: String? = nil,
            itemType: PayPal.Evidence.ItemType? = nil,
            actionInfo: PayPal.ActionInfo? = nil,
            disputeLifeCycleStage: PayPal.Evidence.DisputeLifeCycleStage? = nil
        ) {
            self.evidenceType = evidenceType
            self.evidenceInfo = evidenceInfo
            self.documents = documents
            self.notes = notes
            self.source = source
            self.date = date
            self.itemId = itemId
            self.itemType = itemType
            self.actionInfo = actionInfo
            self.disputeLifeCycleStage = disputeLifeCycleStage
        }
    }
}

extension PayPal.Evidence.EvidenceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PROOF_OF_FULFILLMENT": .proofOfFulfillment
            case "PROOF_OF_REFUND": .proofOfRefund
            case "PROOF_OF_DELIVERY_SIGNATURE": .proofOfDeliverySignature
            case "PROOF_OF_RECEIPT_COPY": .proofOfReceiptCopy
            case "RETURN_POLICY": .returnPolicy
            case "BILLING_AGREEMENT": .billingAgreement
            case "PROOF_OF_RESHIPMENT": .proofOfReshipment
            case "ITEM_DESCRIPTION": .itemDescription
            case "POLICE_REPORT": .policeReport
            case "AFFIDAVIT": .affidavit
            case "PAID_WITH_OTHER_METHOD": .paidWithOtherMethod
            case "COPY_OF_CONTRACT": .copyOfContract
            case "TERMINAL_ATM_RECEIPT": .terminalAtmReceipt
            case "PRICE_DIFFERENCE_REASON": .priceDifferenceReason
            case "SOURCE_CONVERSION_RATE": .sourceConversionRate
            case "BANK_STATEMENT": .bankStatement
            case "CREDIT_DUE_REASON": .creditDueReason
            case "REQUEST_CREDIT_RECEIPT": .requestCreditReceipt
            case "PROOF_OF_RETURN": .proofOfReturn
            case "CREATE": .create
            case "CHANGE_REASON": .changeReason
            case "PROOF_OF_REFUND_OUTSIDE_PAYPAL": .proofOfRefundOutsidePaypal
            case "RECEIPT_OF_MERCHANDISE": .receiptOfMerchandise
            case "CUSTOMS_DOCUMENT": .customsDocument
            case "CUSTOMS_FEE_RECEIPT": .customsFeeReceipt
            case "INFORMATION_ON_RESOLUTION": .informationOnResolution
            case "ADDITIONAL_INFORMATION_OF_ITEM": .additionalInformationOfItem
            case "DETAILS_OF_PURCHASE": .detailsOfPurchase
            case "PROOF_OF_SIGNIFICANT_DIFFERENCE": .proofOfSignificantDifference
            case "PROOF_OF_SOFTWARE_OR_SERVICE_NOT_AS_DESCRIBED": .proofOfSoftwareOrServiceNotAsDescribed
            case "PROOF_OF_CONFISCATION": .proofOfConfiscation
            case "PROOF_OF_DAMAGE": .proofOfDamage
            case "COPY_OF_LAW_ENFORCEMENT_AGENCY_REPORT": .copyOfLawEnforcementAgencyReport
            case "ADDITIONAL_PROOF_OF_SHIPMENT": .additionalProofOfShipment
            case "PROOF_OF_DENIAL_BY_CARRIER": .proofOfDenialByCarrier
            case "THIRDPARTY_PROOF_FOR_DAMAGE_OR_SIGNIFICANT_DIFFERENCE": .thirdpartyProofForDamageOrSignificantDifference
            case "VALID_SUPPORTING_DOCUMENT": .validSupportingDocument
            case "LEGIBLE_SUPPORTING_DOCUMENT": .legibleSupportingDocument
            case "RETURN_TRACKING_INFORMATION": .returnTrackingInformation
            case "DELIVERY_RECEIPT": .deliveryReceipt
            case "PROOF_OF_INSTORE_RECEIPT": .proofOfInstoreReceipt
            case "ADDITIONAL_TRACKING_INFORMATION": .additionalTrackingInformation
            case "PROOF_OF_SHIPMENT_POSTAGE": .proofOfShipmentPostage
            case "ONLINE_TRACKING_INFORMATION": .onlineTrackingInformation
            case "PROOF_OF_INSTORE_REFUND": .proofOfInstoreRefund
            case "PROOF_FOR_SOFTWARE_OR_SERVICE_DELIVERED": .proofForSoftwareOrServiceDelivered
            case "RETURN_ADDRESS_FOR_SHIPPING": .returnAddressForShipping
            case "COPY_OF_THE_EPARCEL_MANIFEST": .copyOfTheEparcelManifest
            case "COPY_OF_SHIPPING_MANIFEST": .copyOfShippingManifest
            case "APPEAL_AFFIDAVIT": .appealAffidavit
            case "RECEIPT_OF_REPLACEMENT": .receiptOfReplacement
            case "COPY_OF_DRIVERS_LICENSE": .copyOfDriversLicense
            case "ACCOUNT_CHANGE_INFORMATION": .accountChangeInformation
            case "DELIVERY_ADDRESS": .deliveryAddress
            case "CONFIRMATION_OF_RESOLUTION": .confirmationOfResolution
            case "MERCHANT_RESPONSE": .merchantResponse
            case "PERMISSION_DESCRIPTION": .permissionDescription
            case "STATUS_OF_MERCHANDISE": .statusOfMerchandise
            case "LOST_CARD_DETAILS": .lostCardDetails
            case "LAST_VALID_TRANSACTION_DETAILS": .lastValidTransactionDetails
            case "ADDITIONAL_PROOF_OF_RETURN": .additionalProofOfReturn
            case "DECLARATION": .declaration
            case "PROOF_OF_MISSING_ITEMS": .proofOfMissingItems
            case "PROOF_OF_EMPTY_PACKAGE_OR_DIFFERENT_ITEM": .proofOfEmptyPackageOrDifferentItem
            case "PROOF_OF_ITEM_NOT_RECEIVED": .proofOfItemNotReceived
            case "ORDER_DETAILS": .orderDetails
            case "LISTING_URL": .listingUrl
            case "SHIPPING_INSURANCE": .shippingInsurance
            case "BUYER_RESPONSE": .buyerResponse
            case "PHOTOS_OF_SHIPPED_ITEM": .photosOfShippedItem
            case "OTHER": .other
            case "CANCELLATION_DETAILS": .cancellationDetails
            case "MERCHANT_CONTACT_DETAILS": .merchantContactDetails
            case "ITEM_DETAILS": .itemDetails
            case "CORRECT_RECIPIENT_INFORMATION": .correctRecipientInformation
            case "EXPLANATION_OF_FUNDS_NOT_DELIVERED": .explanationOfFundsNotDelivered
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .proofOfFulfillment: "PROOF_OF_FULFILLMENT"
        case .proofOfRefund: "PROOF_OF_REFUND"
        case .proofOfDeliverySignature: "PROOF_OF_DELIVERY_SIGNATURE"
        case .proofOfReceiptCopy: "PROOF_OF_RECEIPT_COPY"
        case .returnPolicy: "RETURN_POLICY"
        case .billingAgreement: "BILLING_AGREEMENT"
        case .proofOfReshipment: "PROOF_OF_RESHIPMENT"
        case .itemDescription: "ITEM_DESCRIPTION"
        case .policeReport: "POLICE_REPORT"
        case .affidavit: "AFFIDAVIT"
        case .paidWithOtherMethod: "PAID_WITH_OTHER_METHOD"
        case .copyOfContract: "COPY_OF_CONTRACT"
        case .terminalAtmReceipt: "TERMINAL_ATM_RECEIPT"
        case .priceDifferenceReason: "PRICE_DIFFERENCE_REASON"
        case .sourceConversionRate: "SOURCE_CONVERSION_RATE"
        case .bankStatement: "BANK_STATEMENT"
        case .creditDueReason: "CREDIT_DUE_REASON"
        case .requestCreditReceipt: "REQUEST_CREDIT_RECEIPT"
        case .proofOfReturn: "PROOF_OF_RETURN"
        case .create: "CREATE"
        case .changeReason: "CHANGE_REASON"
        case .proofOfRefundOutsidePaypal: "PROOF_OF_REFUND_OUTSIDE_PAYPAL"
        case .receiptOfMerchandise: "RECEIPT_OF_MERCHANDISE"
        case .customsDocument: "CUSTOMS_DOCUMENT"
        case .customsFeeReceipt: "CUSTOMS_FEE_RECEIPT"
        case .informationOnResolution: "INFORMATION_ON_RESOLUTION"
        case .additionalInformationOfItem: "ADDITIONAL_INFORMATION_OF_ITEM"
        case .detailsOfPurchase: "DETAILS_OF_PURCHASE"
        case .proofOfSignificantDifference: "PROOF_OF_SIGNIFICANT_DIFFERENCE"
        case .proofOfSoftwareOrServiceNotAsDescribed: "PROOF_OF_SOFTWARE_OR_SERVICE_NOT_AS_DESCRIBED"
        case .proofOfConfiscation: "PROOF_OF_CONFISCATION"
        case .proofOfDamage: "PROOF_OF_DAMAGE"
        case .copyOfLawEnforcementAgencyReport: "COPY_OF_LAW_ENFORCEMENT_AGENCY_REPORT"
        case .additionalProofOfShipment: "ADDITIONAL_PROOF_OF_SHIPMENT"
        case .proofOfDenialByCarrier: "PROOF_OF_DENIAL_BY_CARRIER"
        case .thirdpartyProofForDamageOrSignificantDifference: "THIRDPARTY_PROOF_FOR_DAMAGE_OR_SIGNIFICANT_DIFFERENCE"
        case .validSupportingDocument: "VALID_SUPPORTING_DOCUMENT"
        case .legibleSupportingDocument: "LEGIBLE_SUPPORTING_DOCUMENT"
        case .returnTrackingInformation: "RETURN_TRACKING_INFORMATION"
        case .deliveryReceipt: "DELIVERY_RECEIPT"
        case .proofOfInstoreReceipt: "PROOF_OF_INSTORE_RECEIPT"
        case .additionalTrackingInformation: "ADDITIONAL_TRACKING_INFORMATION"
        case .proofOfShipmentPostage: "PROOF_OF_SHIPMENT_POSTAGE"
        case .onlineTrackingInformation: "ONLINE_TRACKING_INFORMATION"
        case .proofOfInstoreRefund: "PROOF_OF_INSTORE_REFUND"
        case .proofForSoftwareOrServiceDelivered: "PROOF_FOR_SOFTWARE_OR_SERVICE_DELIVERED"
        case .returnAddressForShipping: "RETURN_ADDRESS_FOR_SHIPPING"
        case .copyOfTheEparcelManifest: "COPY_OF_THE_EPARCEL_MANIFEST"
        case .copyOfShippingManifest: "COPY_OF_SHIPPING_MANIFEST"
        case .appealAffidavit: "APPEAL_AFFIDAVIT"
        case .receiptOfReplacement: "RECEIPT_OF_REPLACEMENT"
        case .copyOfDriversLicense: "COPY_OF_DRIVERS_LICENSE"
        case .accountChangeInformation: "ACCOUNT_CHANGE_INFORMATION"
        case .deliveryAddress: "DELIVERY_ADDRESS"
        case .confirmationOfResolution: "CONFIRMATION_OF_RESOLUTION"
        case .merchantResponse: "MERCHANT_RESPONSE"
        case .permissionDescription: "PERMISSION_DESCRIPTION"
        case .statusOfMerchandise: "STATUS_OF_MERCHANDISE"
        case .lostCardDetails: "LOST_CARD_DETAILS"
        case .lastValidTransactionDetails: "LAST_VALID_TRANSACTION_DETAILS"
        case .additionalProofOfReturn: "ADDITIONAL_PROOF_OF_RETURN"
        case .declaration: "DECLARATION"
        case .proofOfMissingItems: "PROOF_OF_MISSING_ITEMS"
        case .proofOfEmptyPackageOrDifferentItem: "PROOF_OF_EMPTY_PACKAGE_OR_DIFFERENT_ITEM"
        case .proofOfItemNotReceived: "PROOF_OF_ITEM_NOT_RECEIVED"
        case .orderDetails: "ORDER_DETAILS"
        case .listingUrl: "LISTING_URL"
        case .shippingInsurance: "SHIPPING_INSURANCE"
        case .buyerResponse: "BUYER_RESPONSE"
        case .photosOfShippedItem: "PHOTOS_OF_SHIPPED_ITEM"
        case .other: "OTHER"
        case .cancellationDetails: "CANCELLATION_DETAILS"
        case .merchantContactDetails: "MERCHANT_CONTACT_DETAILS"
        case .itemDetails: "ITEM_DETAILS"
        case .correctRecipientInformation: "CORRECT_RECIPIENT_INFORMATION"
        case .explanationOfFundsNotDelivered: "EXPLANATION_OF_FUNDS_NOT_DELIVERED"
        case .otherValue(let value): value
        }
    }
}

extension PayPal.Evidence.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "REQUESTED_FROM_BUYER": .requestedFromBuyer
            case "REQUESTED_FROM_SELLER": .requestedFromSeller
            case "SUBMITTED_BY_BUYER": .submittedByBuyer
            case "SUBMITTED_BY_SELLER": .submittedBySeller
            case "SUBMITTED_BY_PARTNER": .submittedByPartner
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .requestedFromBuyer: "REQUESTED_FROM_BUYER"
        case .requestedFromSeller: "REQUESTED_FROM_SELLER"
        case .submittedByBuyer: "SUBMITTED_BY_BUYER"
        case .submittedBySeller: "SUBMITTED_BY_SELLER"
        case .submittedByPartner: "SUBMITTED_BY_PARTNER"
        case .other(let value): value
        }
    }
}

extension PayPal.Evidence.ItemType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PRODUCT": .product
            case "SERVICE": .service
            case "BOOKING": .booking
            case "DIGITAL_DOWNLOAD": .digitalDownload
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .product: "PRODUCT"
        case .service: "SERVICE"
        case .booking: "BOOKING"
        case .digitalDownload: "DIGITAL_DOWNLOAD"
        case .other(let value): value
        }
    }
}

extension PayPal.Evidence.DisputeLifeCycleStage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INQUIRY": .inquiry
            case "CHARGEBACK": .chargeback
            case "PRE_ARBITRATION": .preArbitration
            case "ARBITRATION": .arbitration
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inquiry: "INQUIRY"
        case .chargeback: "CHARGEBACK"
        case .preArbitration: "PRE_ARBITRATION"
        case .arbitration: "ARBITRATION"
        case .other(let value): value
        }
    }
}

extension PayPal.Evidence {
    public enum EvidenceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case proofOfFulfillment
        case proofOfRefund
        case proofOfDeliverySignature
        case proofOfReceiptCopy
        case returnPolicy
        case billingAgreement
        case proofOfReshipment
        case itemDescription
        case policeReport
        case affidavit
        case paidWithOtherMethod
        case copyOfContract
        case terminalAtmReceipt
        case priceDifferenceReason
        case sourceConversionRate
        case bankStatement
        case creditDueReason
        case requestCreditReceipt
        case proofOfReturn
        case create
        case changeReason
        case proofOfRefundOutsidePaypal
        case receiptOfMerchandise
        case customsDocument
        case customsFeeReceipt
        case informationOnResolution
        case additionalInformationOfItem
        case detailsOfPurchase
        case proofOfSignificantDifference
        case proofOfSoftwareOrServiceNotAsDescribed
        case proofOfConfiscation
        case proofOfDamage
        case copyOfLawEnforcementAgencyReport
        case additionalProofOfShipment
        case proofOfDenialByCarrier
        case thirdpartyProofForDamageOrSignificantDifference
        case validSupportingDocument
        case legibleSupportingDocument
        case returnTrackingInformation
        case deliveryReceipt
        case proofOfInstoreReceipt
        case additionalTrackingInformation
        case proofOfShipmentPostage
        case onlineTrackingInformation
        case proofOfInstoreRefund
        case proofForSoftwareOrServiceDelivered
        case returnAddressForShipping
        case copyOfTheEparcelManifest
        case copyOfShippingManifest
        case appealAffidavit
        case receiptOfReplacement
        case copyOfDriversLicense
        case accountChangeInformation
        case deliveryAddress
        case confirmationOfResolution
        case merchantResponse
        case permissionDescription
        case statusOfMerchandise
        case lostCardDetails
        case lastValidTransactionDetails
        case additionalProofOfReturn
        case declaration
        case proofOfMissingItems
        case proofOfEmptyPackageOrDifferentItem
        case proofOfItemNotReceived
        case orderDetails
        case listingUrl
        case shippingInsurance
        case buyerResponse
        case photosOfShippedItem
        case other
        case cancellationDetails
        case merchantContactDetails
        case itemDetails
        case correctRecipientInformation
        case explanationOfFundsNotDelivered
        case otherValue(String)
    }
}

extension PayPal.Evidence {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case requestedFromBuyer
        case requestedFromSeller
        case submittedByBuyer
        case submittedBySeller
        case submittedByPartner
        case other(String)
    }
}

extension PayPal.Evidence {
    public enum ItemType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case product
        case service
        case booking
        case digitalDownload
        case other(String)
    }
}

extension PayPal.Evidence {
    public enum DisputeLifeCycleStage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inquiry
        case chargeback
        case preArbitration
        case arbitration
        case other(String)
    }
}
