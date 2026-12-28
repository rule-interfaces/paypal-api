public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Adjudication: Hashable, Sendable, JSON.Coded {
        public var type: PayPal.Adjudication.TypeValue
        public var adjudicationTime: String
        public var reason: PayPal.Adjudication.Reason?
        public var disputeLifeCycleStage: PayPal.Adjudication.DisputeLifeCycleStage?

        public init(type: PayPal.Adjudication.TypeValue, adjudicationTime: String, reason: PayPal.Adjudication.Reason? = nil, disputeLifeCycleStage: PayPal.Adjudication.DisputeLifeCycleStage? = nil) {
            self.type = type
            self.adjudicationTime = adjudicationTime
            self.reason = reason
            self.disputeLifeCycleStage = disputeLifeCycleStage
        }
    }
}

extension PayPal.Adjudication.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DENY_BUYER": .denyBuyer
            case "PAYOUT_TO_BUYER": .payoutToBuyer
            case "PAYOUT_TO_SELLER": .payoutToSeller
            case "RECOVER_FROM_SELLER": .recoverFromSeller
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .denyBuyer: "DENY_BUYER"
        case .payoutToBuyer: "PAYOUT_TO_BUYER"
        case .payoutToSeller: "PAYOUT_TO_SELLER"
        case .recoverFromSeller: "RECOVER_FROM_SELLER"
        case .other(let value): value
        }
    }
}

extension PayPal.Adjudication.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AMOUNT_DIFFERENCE_EXPECTED_DUE_TO_FEES": .amountDifferenceExpectedDueToFees
            case "BILLING_AGREEMENT_CHANGE_DISCLOSED": .billingAgreementChangeDisclosed
            case "BILLING_AGREEMENT_CHANGE_NOT_DISCLOSED": .billingAgreementChangeNotDisclosed
            case "BILLING_AGREEMENT_DATE_CHANGE_DISCLOSED": .billingAgreementDateChangeDisclosed
            case "BILLING_AGREEMENT_DATE_CHANGE_NOT_DISCLOSED": .billingAgreementDateChangeNotDisclosed
            case "BUYER_ATTEMPTED_RETURN": .buyerAttemptedReturn
            case "BUYER_BILLED_ONLY_ONCE": .buyerBilledOnlyOnce
            case "BUYER_CANCELLED_CASE": .buyerCancelledCase
            case "BUYER_CANCELLED_SERVICE": .buyerCancelledService
            case "BUYER_FAILED_TO_DESCRIBE_ISSUE": .buyerFailedToDescribeIssue
            case "BUYER_HAS_POSSESSION_OF_THE_MERCHANDISE_OR_SERVICE": .buyerHasPossessionOfTheMerchandiseOrService
            case "BUYER_MADE_NO_ATTEMPT_TO_RESOLVE_WITH_SELLER": .buyerMadeNoAttemptToResolveWithSeller
            case "BUYER_NOT_IN_POSSESSION_OF_ITEM_TO_RETURN": .buyerNotInPossessionOfItemToReturn
            case "BUYER_PROVIDED_CREDIT_RECEIPT": .buyerProvidedCreditReceipt
            case "BUYER_RECEIVED_DUPLICATE_REFUND": .buyerReceivedDuplicateRefund
            case "CANCELLED_PER_TERMS_OF_BILLING_AGREEMENT": .cancelledPerTermsOfBillingAgreement
            case "CARD_NOT_STOLEN": .cardNotStolen
            case "CARD_NOT_STOLEN_BEFORE_AUTH": .cardNotStolenBeforeAuth
            case "CUSTOMER_RECOGNIZES_TRANSACTION": .customerRecognizesTransaction
            case "DECISION_BASED_ON_AVAILABLE_INFORMATION": .decisionBasedOnAvailableInformation
            case "DELIVERY_AFTER_EXPECTED_DELIVERY_DATE": .deliveryAfterExpectedDeliveryDate
            case "DELIVERY_DUE_WITHIN_EXPECTED_DELIVERY_DATE": .deliveryDueWithinExpectedDeliveryDate
            case "DELIVERY_OR_SERVICE_REFUSED": .deliveryOrServiceRefused
            case "DOCUMENTATION_MATCHES_AMOUNT_CHARGED": .documentationMatchesAmountCharged
            case "DOCUMENTATION_MATCHES_AMOUNT_IN_PAYPAL_ACCOUNT": .documentationMatchesAmountInPaypalAccount
            case "DUPLICATE_ADD_FUNDS": .duplicateAddFunds
            case "EFFORTLESS_SELLER_PROTECTION": .effortlessSellerProtection
            case "IN_PERSON_DELIVERY": .inPersonDelivery
            case "INELIGIBLE_BUYER_PROTECTION_POLICY": .ineligibleBuyerProtectionPolicy
            case "INELIGIBLE_SELLER_PROTECTION_POLICY": .ineligibleSellerProtectionPolicy
            case "INQUIRY_OFFER_ITEM_REPLACED": .inquiryOfferItemReplaced
            case "INQUIRY_OFFER_PARTIAL_REFUND": .inquiryOfferPartialRefund
            case "INQUIRY_OFFER_REFUND_WITH_ITEM_RETURN": .inquiryOfferRefundWithItemReturn
            case "INQUIRY_OFFER_REFUND_WITH_REPLACEMENT": .inquiryOfferRefundWithReplacement
            case "INVALID_APPEAL_REASON": .invalidAppealReason
            case "INVALID_CHARGEBACK_SELLER_FAVOUR": .invalidChargebackSellerFavour
            case "INVALID_DELIVERY_PROOF": .invalidDeliveryProof
            case "INVALID_DELIVERY_PROOF_SIGNATURE": .invalidDeliveryProofSignature
            case "INVALID_DOCUMENTATION": .invalidDocumentation
            case "INVALID_PROOF_OF_SHIPMENT": .invalidProofOfShipment
            case "INVALID_REFUND_PROOF": .invalidRefundProof
            case "INVALID_RETURN_DELIVERY_NO_SIGNATURE_PROOF": .invalidReturnDeliveryNoSignatureProof
            case "INVALID_RETURN_DELIVERY_PROOF": .invalidReturnDeliveryProof
            case "INVALID_TRACKING": .invalidTracking
            case "ITEM_ALTERED_REPAIRED": .itemAlteredRepaired
            case "ITEM_NOT_AS_ADVERTISED": .itemNotAsAdvertised
            case "ITEM_NOT_AS_DESCRIBED": .itemNotAsDescribed
            case "ITEM_NOT_DAMAGED": .itemNotDamaged
            case "ITEM_NOT_DELIVERED": .itemNotDelivered
            case "ITEM_NOT_RETURNED_TO_SELLER": .itemNotReturnedToSeller
            case "ITEM_NOT_SHIPPED": .itemNotShipped
            case "ITEM_OF_DIFFERENT_QUALITY_OR_QUANTITY": .itemOfDifferentQualityOrQuantity
            case "ITEM_OUT_OF_STOCK_AND_NOT_DELIVERED": .itemOutOfStockAndNotDelivered
            case "ITEM_RETURNED_TO_SELLER": .itemReturnedToSeller
            case "ITEM_SERVICE_MISREPRESENTED": .itemServiceMisrepresented
            case "ITEM_SERVICE_NOT_MISREPRESENTED": .itemServiceNotMisrepresented
            case "ITEM_SERVICE_RECEIVED_BY_BUYER": .itemServiceReceivedByBuyer
            case "ITEM_SOLD_AS_DESCRIBED": .itemSoldAsDescribed
            case "ITEM_VALUE_UNAFFECTED": .itemValueUnaffected
            case "MULTIPLE_APPEALS_WITH_SAME_REASON": .multipleAppealsWithSameReason
            case "NO_DOCUMENTATION_FROM_BUYER": .noDocumentationFromBuyer
            case "NO_DOCUMENTATION_SUPPORTING_DUE_OF_CREDIT": .noDocumentationSupportingDueOfCredit
            case "NO_PROOF_OF_DELIVERY": .noProofOfDelivery
            case "NO_PROOF_OF_DELIVERY_INTANGIBLE": .noProofOfDeliveryIntangible
            case "NO_PROTECTION_FOR_DIGITAL_GOODS_SERVICE": .noProtectionForDigitalGoodsService
            case "NO_RESPONSE_FROM_BUYER": .noResponseFromBuyer
            case "NO_RESPONSE_FROM_BUYER_FOR_ADDITIONAL_INFO_REQUEST": .noResponseFromBuyerForAdditionalInfoRequest
            case "NO_SELLER_RESPONSE": .noSellerResponse
            case "NO_SELLER_RESPONSE_FOR_ADDITIONAL_INFO_REQUEST": .noSellerResponseForAdditionalInfoRequest
            case "NO_VALID_SHIPMENT_PROOF": .noValidShipmentProof
            case "NOT_A_BILLING_ERROR": .notABillingError
            case "NOT_AN_UNAUTHORIZED_TRANSACTION": .notAnUnauthorizedTransaction
            case "NOT_DUPLICATE_FUNDS_ADDED_ONCE": .notDuplicateFundsAddedOnce
            case "NOT_DUPLICATE_FUNDS_WITHDRAWN_ONCE": .notDuplicateFundsWithdrawnOnce
            case "NOT_SHIPPED_TO_CORRECT_ADDRESS": .notShippedToCorrectAddress
            case "PARTIAL_REFUND_ISSUED_FOR_MISSING_ITEMS": .partialRefundIssuedForMissingItems
            case "PARTIAL_REFUND_OFFER_ACCEPTED": .partialRefundOfferAccepted
            case "PAYMENT_REVERSED_ALREADY": .paymentReversedAlready
            case "POS_SUBMITTED_INSTEAD_OF_POD": .posSubmittedInsteadOfPod
            case "PREAUTH_INSTALLMENT_DUE": .preauthInstallmentDue
            case "PROOF_OF_BILLING_AFTER_CANCELLATION_ACCEPTED": .proofOfBillingAfterCancellationAccepted
            case "PROOF_OF_DUPLICATE_DENIED_OR_INSUFFICIENT": .proofOfDuplicateDeniedOrInsufficient
            case "PROOF_OF_INCORRECT_TRANSACTION_AMOUNT_ACCEPTED": .proofOfIncorrectTransactionAmountAccepted
            case "PROOF_OF_PAID_BY_OTHER_MEANS_NOT_SUBMITTED": .proofOfPaidByOtherMeansNotSubmitted
            case "PROOF_OF_TRACKING_NOT_SUBMITTED": .proofOfTrackingNotSubmitted
            case "PROTECTED_BY_PAYPAL": .protectedByPaypal
            case "REPRESENTED_BY_PAYPAL": .representedByPaypal
            case "SELLER_ACCEPTED_MULTIPLE_PAYMENTS": .sellerAcceptedMultiplePayments
            case "SELLER_AGREED_REFUND_WITHOUT_RETURN": .sellerAgreedRefundWithoutReturn
            case "SELLER_AGREED_TO_ISSUE_CREDIT": .sellerAgreedToIssueCredit
            case "SELLER_ISSUED_CREDIT_TO_BUYER": .sellerIssuedCreditToBuyer
            case "SELLER_ISSUED_REFUND": .sellerIssuedRefund
            case "SELLER_NOT_REACHABLE": .sellerNotReachable
            case "SELLER_RECEIVED_PAYMENT_TWICE_OR_FOR_REPLACEMENT": .sellerReceivedPaymentTwiceOrForReplacement
            case "SELLER_REFUSED_REFUND": .sellerRefusedRefund
            case "SELLER_REFUSED_RETURN": .sellerRefusedReturn
            case "SELLER_SURCHARGED_BUYER": .sellerSurchargedBuyer
            case "SERVICE_NOT_COMPLETED_AS_AGREED": .serviceNotCompletedAsAgreed
            case "SHIPPING_COMPANY_WONT_SHIP": .shippingCompanyWontShip
            case "TRACKING_PROOF_NOT_ENOUGH": .trackingProofNotEnough
            case "TRANSACTION_AUTHORIZED_BY_CARDHOLDER": .transactionAuthorizedByCardholder
            case "TRANSACTION_CANCELLED_AFTER_AUTHORIZATION_DATE": .transactionCancelledAfterAuthorizationDate
            case "TRANSACTION_CANCELLED_BEFORE_SHIPMENT_SERVICE_DATE": .transactionCancelledBeforeShipmentServiceDate
            case "TRANSACTION_MATCHES_BUYER_SPENDING_PATTERN": .transactionMatchesBuyerSpendingPattern
            case "TRANSACTION_PROCESSED_CORRECTLY": .transactionProcessedCorrectly
            case "TRUSTED_BUYER_PAYOUT": .trustedBuyerPayout
            case "UNUSED_SHIPPING_LABEL": .unusedShippingLabel
            case "VALID_PROOF_OF_DELIVERY": .validProofOfDelivery
            case "VALID_PROOF_OF_DELIVERY_WITH_SIGNATURE": .validProofOfDeliveryWithSignature
            case "VALID_PROOF_OF_REFUND": .validProofOfRefund
            case "VALID_PROOF_SUPPORTING_CLAIM": .validProofSupportingClaim
            case "VALID_RETURN_DELIVERY_PROOF": .validReturnDeliveryProof
            case "VALID_RETURN_DELIVERY_PROOF_WITH_SIGNATURE": .validReturnDeliveryProofWithSignature
            case "VALID_SHIPMENT_PROOF": .validShipmentProof
            case "VALUE_AFFECTED_SIGNIFICANTLY": .valueAffectedSignificantly
            case "PROTECTION_POLICY_APPLIES": .protectionPolicyApplies
            case "SNAD_DELAYED_FILING": .snadDelayedFiling
            case "FUNDS_TRANSFERRED_TO_INCORRECT_RECIPIENT": .fundsTransferredToIncorrectRecipient
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .amountDifferenceExpectedDueToFees: "AMOUNT_DIFFERENCE_EXPECTED_DUE_TO_FEES"
        case .billingAgreementChangeDisclosed: "BILLING_AGREEMENT_CHANGE_DISCLOSED"
        case .billingAgreementChangeNotDisclosed: "BILLING_AGREEMENT_CHANGE_NOT_DISCLOSED"
        case .billingAgreementDateChangeDisclosed: "BILLING_AGREEMENT_DATE_CHANGE_DISCLOSED"
        case .billingAgreementDateChangeNotDisclosed: "BILLING_AGREEMENT_DATE_CHANGE_NOT_DISCLOSED"
        case .buyerAttemptedReturn: "BUYER_ATTEMPTED_RETURN"
        case .buyerBilledOnlyOnce: "BUYER_BILLED_ONLY_ONCE"
        case .buyerCancelledCase: "BUYER_CANCELLED_CASE"
        case .buyerCancelledService: "BUYER_CANCELLED_SERVICE"
        case .buyerFailedToDescribeIssue: "BUYER_FAILED_TO_DESCRIBE_ISSUE"
        case .buyerHasPossessionOfTheMerchandiseOrService: "BUYER_HAS_POSSESSION_OF_THE_MERCHANDISE_OR_SERVICE"
        case .buyerMadeNoAttemptToResolveWithSeller: "BUYER_MADE_NO_ATTEMPT_TO_RESOLVE_WITH_SELLER"
        case .buyerNotInPossessionOfItemToReturn: "BUYER_NOT_IN_POSSESSION_OF_ITEM_TO_RETURN"
        case .buyerProvidedCreditReceipt: "BUYER_PROVIDED_CREDIT_RECEIPT"
        case .buyerReceivedDuplicateRefund: "BUYER_RECEIVED_DUPLICATE_REFUND"
        case .cancelledPerTermsOfBillingAgreement: "CANCELLED_PER_TERMS_OF_BILLING_AGREEMENT"
        case .cardNotStolen: "CARD_NOT_STOLEN"
        case .cardNotStolenBeforeAuth: "CARD_NOT_STOLEN_BEFORE_AUTH"
        case .customerRecognizesTransaction: "CUSTOMER_RECOGNIZES_TRANSACTION"
        case .decisionBasedOnAvailableInformation: "DECISION_BASED_ON_AVAILABLE_INFORMATION"
        case .deliveryAfterExpectedDeliveryDate: "DELIVERY_AFTER_EXPECTED_DELIVERY_DATE"
        case .deliveryDueWithinExpectedDeliveryDate: "DELIVERY_DUE_WITHIN_EXPECTED_DELIVERY_DATE"
        case .deliveryOrServiceRefused: "DELIVERY_OR_SERVICE_REFUSED"
        case .documentationMatchesAmountCharged: "DOCUMENTATION_MATCHES_AMOUNT_CHARGED"
        case .documentationMatchesAmountInPaypalAccount: "DOCUMENTATION_MATCHES_AMOUNT_IN_PAYPAL_ACCOUNT"
        case .duplicateAddFunds: "DUPLICATE_ADD_FUNDS"
        case .effortlessSellerProtection: "EFFORTLESS_SELLER_PROTECTION"
        case .inPersonDelivery: "IN_PERSON_DELIVERY"
        case .ineligibleBuyerProtectionPolicy: "INELIGIBLE_BUYER_PROTECTION_POLICY"
        case .ineligibleSellerProtectionPolicy: "INELIGIBLE_SELLER_PROTECTION_POLICY"
        case .inquiryOfferItemReplaced: "INQUIRY_OFFER_ITEM_REPLACED"
        case .inquiryOfferPartialRefund: "INQUIRY_OFFER_PARTIAL_REFUND"
        case .inquiryOfferRefundWithItemReturn: "INQUIRY_OFFER_REFUND_WITH_ITEM_RETURN"
        case .inquiryOfferRefundWithReplacement: "INQUIRY_OFFER_REFUND_WITH_REPLACEMENT"
        case .invalidAppealReason: "INVALID_APPEAL_REASON"
        case .invalidChargebackSellerFavour: "INVALID_CHARGEBACK_SELLER_FAVOUR"
        case .invalidDeliveryProof: "INVALID_DELIVERY_PROOF"
        case .invalidDeliveryProofSignature: "INVALID_DELIVERY_PROOF_SIGNATURE"
        case .invalidDocumentation: "INVALID_DOCUMENTATION"
        case .invalidProofOfShipment: "INVALID_PROOF_OF_SHIPMENT"
        case .invalidRefundProof: "INVALID_REFUND_PROOF"
        case .invalidReturnDeliveryNoSignatureProof: "INVALID_RETURN_DELIVERY_NO_SIGNATURE_PROOF"
        case .invalidReturnDeliveryProof: "INVALID_RETURN_DELIVERY_PROOF"
        case .invalidTracking: "INVALID_TRACKING"
        case .itemAlteredRepaired: "ITEM_ALTERED_REPAIRED"
        case .itemNotAsAdvertised: "ITEM_NOT_AS_ADVERTISED"
        case .itemNotAsDescribed: "ITEM_NOT_AS_DESCRIBED"
        case .itemNotDamaged: "ITEM_NOT_DAMAGED"
        case .itemNotDelivered: "ITEM_NOT_DELIVERED"
        case .itemNotReturnedToSeller: "ITEM_NOT_RETURNED_TO_SELLER"
        case .itemNotShipped: "ITEM_NOT_SHIPPED"
        case .itemOfDifferentQualityOrQuantity: "ITEM_OF_DIFFERENT_QUALITY_OR_QUANTITY"
        case .itemOutOfStockAndNotDelivered: "ITEM_OUT_OF_STOCK_AND_NOT_DELIVERED"
        case .itemReturnedToSeller: "ITEM_RETURNED_TO_SELLER"
        case .itemServiceMisrepresented: "ITEM_SERVICE_MISREPRESENTED"
        case .itemServiceNotMisrepresented: "ITEM_SERVICE_NOT_MISREPRESENTED"
        case .itemServiceReceivedByBuyer: "ITEM_SERVICE_RECEIVED_BY_BUYER"
        case .itemSoldAsDescribed: "ITEM_SOLD_AS_DESCRIBED"
        case .itemValueUnaffected: "ITEM_VALUE_UNAFFECTED"
        case .multipleAppealsWithSameReason: "MULTIPLE_APPEALS_WITH_SAME_REASON"
        case .noDocumentationFromBuyer: "NO_DOCUMENTATION_FROM_BUYER"
        case .noDocumentationSupportingDueOfCredit: "NO_DOCUMENTATION_SUPPORTING_DUE_OF_CREDIT"
        case .noProofOfDelivery: "NO_PROOF_OF_DELIVERY"
        case .noProofOfDeliveryIntangible: "NO_PROOF_OF_DELIVERY_INTANGIBLE"
        case .noProtectionForDigitalGoodsService: "NO_PROTECTION_FOR_DIGITAL_GOODS_SERVICE"
        case .noResponseFromBuyer: "NO_RESPONSE_FROM_BUYER"
        case .noResponseFromBuyerForAdditionalInfoRequest: "NO_RESPONSE_FROM_BUYER_FOR_ADDITIONAL_INFO_REQUEST"
        case .noSellerResponse: "NO_SELLER_RESPONSE"
        case .noSellerResponseForAdditionalInfoRequest: "NO_SELLER_RESPONSE_FOR_ADDITIONAL_INFO_REQUEST"
        case .noValidShipmentProof: "NO_VALID_SHIPMENT_PROOF"
        case .notABillingError: "NOT_A_BILLING_ERROR"
        case .notAnUnauthorizedTransaction: "NOT_AN_UNAUTHORIZED_TRANSACTION"
        case .notDuplicateFundsAddedOnce: "NOT_DUPLICATE_FUNDS_ADDED_ONCE"
        case .notDuplicateFundsWithdrawnOnce: "NOT_DUPLICATE_FUNDS_WITHDRAWN_ONCE"
        case .notShippedToCorrectAddress: "NOT_SHIPPED_TO_CORRECT_ADDRESS"
        case .partialRefundIssuedForMissingItems: "PARTIAL_REFUND_ISSUED_FOR_MISSING_ITEMS"
        case .partialRefundOfferAccepted: "PARTIAL_REFUND_OFFER_ACCEPTED"
        case .paymentReversedAlready: "PAYMENT_REVERSED_ALREADY"
        case .posSubmittedInsteadOfPod: "POS_SUBMITTED_INSTEAD_OF_POD"
        case .preauthInstallmentDue: "PREAUTH_INSTALLMENT_DUE"
        case .proofOfBillingAfterCancellationAccepted: "PROOF_OF_BILLING_AFTER_CANCELLATION_ACCEPTED"
        case .proofOfDuplicateDeniedOrInsufficient: "PROOF_OF_DUPLICATE_DENIED_OR_INSUFFICIENT"
        case .proofOfIncorrectTransactionAmountAccepted: "PROOF_OF_INCORRECT_TRANSACTION_AMOUNT_ACCEPTED"
        case .proofOfPaidByOtherMeansNotSubmitted: "PROOF_OF_PAID_BY_OTHER_MEANS_NOT_SUBMITTED"
        case .proofOfTrackingNotSubmitted: "PROOF_OF_TRACKING_NOT_SUBMITTED"
        case .protectedByPaypal: "PROTECTED_BY_PAYPAL"
        case .representedByPaypal: "REPRESENTED_BY_PAYPAL"
        case .sellerAcceptedMultiplePayments: "SELLER_ACCEPTED_MULTIPLE_PAYMENTS"
        case .sellerAgreedRefundWithoutReturn: "SELLER_AGREED_REFUND_WITHOUT_RETURN"
        case .sellerAgreedToIssueCredit: "SELLER_AGREED_TO_ISSUE_CREDIT"
        case .sellerIssuedCreditToBuyer: "SELLER_ISSUED_CREDIT_TO_BUYER"
        case .sellerIssuedRefund: "SELLER_ISSUED_REFUND"
        case .sellerNotReachable: "SELLER_NOT_REACHABLE"
        case .sellerReceivedPaymentTwiceOrForReplacement: "SELLER_RECEIVED_PAYMENT_TWICE_OR_FOR_REPLACEMENT"
        case .sellerRefusedRefund: "SELLER_REFUSED_REFUND"
        case .sellerRefusedReturn: "SELLER_REFUSED_RETURN"
        case .sellerSurchargedBuyer: "SELLER_SURCHARGED_BUYER"
        case .serviceNotCompletedAsAgreed: "SERVICE_NOT_COMPLETED_AS_AGREED"
        case .shippingCompanyWontShip: "SHIPPING_COMPANY_WONT_SHIP"
        case .trackingProofNotEnough: "TRACKING_PROOF_NOT_ENOUGH"
        case .transactionAuthorizedByCardholder: "TRANSACTION_AUTHORIZED_BY_CARDHOLDER"
        case .transactionCancelledAfterAuthorizationDate: "TRANSACTION_CANCELLED_AFTER_AUTHORIZATION_DATE"
        case .transactionCancelledBeforeShipmentServiceDate: "TRANSACTION_CANCELLED_BEFORE_SHIPMENT_SERVICE_DATE"
        case .transactionMatchesBuyerSpendingPattern: "TRANSACTION_MATCHES_BUYER_SPENDING_PATTERN"
        case .transactionProcessedCorrectly: "TRANSACTION_PROCESSED_CORRECTLY"
        case .trustedBuyerPayout: "TRUSTED_BUYER_PAYOUT"
        case .unusedShippingLabel: "UNUSED_SHIPPING_LABEL"
        case .validProofOfDelivery: "VALID_PROOF_OF_DELIVERY"
        case .validProofOfDeliveryWithSignature: "VALID_PROOF_OF_DELIVERY_WITH_SIGNATURE"
        case .validProofOfRefund: "VALID_PROOF_OF_REFUND"
        case .validProofSupportingClaim: "VALID_PROOF_SUPPORTING_CLAIM"
        case .validReturnDeliveryProof: "VALID_RETURN_DELIVERY_PROOF"
        case .validReturnDeliveryProofWithSignature: "VALID_RETURN_DELIVERY_PROOF_WITH_SIGNATURE"
        case .validShipmentProof: "VALID_SHIPMENT_PROOF"
        case .valueAffectedSignificantly: "VALUE_AFFECTED_SIGNIFICANTLY"
        case .protectionPolicyApplies: "PROTECTION_POLICY_APPLIES"
        case .snadDelayedFiling: "SNAD_DELAYED_FILING"
        case .fundsTransferredToIncorrectRecipient: "FUNDS_TRANSFERRED_TO_INCORRECT_RECIPIENT"
        case .other(let value): value
        }
    }
}

extension PayPal.Adjudication.DisputeLifeCycleStage {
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

extension PayPal.Adjudication {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case denyBuyer
        case payoutToBuyer
        case payoutToSeller
        case recoverFromSeller
        case other(String)
    }
}

extension PayPal.Adjudication {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amountDifferenceExpectedDueToFees
        case billingAgreementChangeDisclosed
        case billingAgreementChangeNotDisclosed
        case billingAgreementDateChangeDisclosed
        case billingAgreementDateChangeNotDisclosed
        case buyerAttemptedReturn
        case buyerBilledOnlyOnce
        case buyerCancelledCase
        case buyerCancelledService
        case buyerFailedToDescribeIssue
        case buyerHasPossessionOfTheMerchandiseOrService
        case buyerMadeNoAttemptToResolveWithSeller
        case buyerNotInPossessionOfItemToReturn
        case buyerProvidedCreditReceipt
        case buyerReceivedDuplicateRefund
        case cancelledPerTermsOfBillingAgreement
        case cardNotStolen
        case cardNotStolenBeforeAuth
        case customerRecognizesTransaction
        case decisionBasedOnAvailableInformation
        case deliveryAfterExpectedDeliveryDate
        case deliveryDueWithinExpectedDeliveryDate
        case deliveryOrServiceRefused
        case documentationMatchesAmountCharged
        case documentationMatchesAmountInPaypalAccount
        case duplicateAddFunds
        case effortlessSellerProtection
        case inPersonDelivery
        case ineligibleBuyerProtectionPolicy
        case ineligibleSellerProtectionPolicy
        case inquiryOfferItemReplaced
        case inquiryOfferPartialRefund
        case inquiryOfferRefundWithItemReturn
        case inquiryOfferRefundWithReplacement
        case invalidAppealReason
        case invalidChargebackSellerFavour
        case invalidDeliveryProof
        case invalidDeliveryProofSignature
        case invalidDocumentation
        case invalidProofOfShipment
        case invalidRefundProof
        case invalidReturnDeliveryNoSignatureProof
        case invalidReturnDeliveryProof
        case invalidTracking
        case itemAlteredRepaired
        case itemNotAsAdvertised
        case itemNotAsDescribed
        case itemNotDamaged
        case itemNotDelivered
        case itemNotReturnedToSeller
        case itemNotShipped
        case itemOfDifferentQualityOrQuantity
        case itemOutOfStockAndNotDelivered
        case itemReturnedToSeller
        case itemServiceMisrepresented
        case itemServiceNotMisrepresented
        case itemServiceReceivedByBuyer
        case itemSoldAsDescribed
        case itemValueUnaffected
        case multipleAppealsWithSameReason
        case noDocumentationFromBuyer
        case noDocumentationSupportingDueOfCredit
        case noProofOfDelivery
        case noProofOfDeliveryIntangible
        case noProtectionForDigitalGoodsService
        case noResponseFromBuyer
        case noResponseFromBuyerForAdditionalInfoRequest
        case noSellerResponse
        case noSellerResponseForAdditionalInfoRequest
        case noValidShipmentProof
        case notABillingError
        case notAnUnauthorizedTransaction
        case notDuplicateFundsAddedOnce
        case notDuplicateFundsWithdrawnOnce
        case notShippedToCorrectAddress
        case partialRefundIssuedForMissingItems
        case partialRefundOfferAccepted
        case paymentReversedAlready
        case posSubmittedInsteadOfPod
        case preauthInstallmentDue
        case proofOfBillingAfterCancellationAccepted
        case proofOfDuplicateDeniedOrInsufficient
        case proofOfIncorrectTransactionAmountAccepted
        case proofOfPaidByOtherMeansNotSubmitted
        case proofOfTrackingNotSubmitted
        case protectedByPaypal
        case representedByPaypal
        case sellerAcceptedMultiplePayments
        case sellerAgreedRefundWithoutReturn
        case sellerAgreedToIssueCredit
        case sellerIssuedCreditToBuyer
        case sellerIssuedRefund
        case sellerNotReachable
        case sellerReceivedPaymentTwiceOrForReplacement
        case sellerRefusedRefund
        case sellerRefusedReturn
        case sellerSurchargedBuyer
        case serviceNotCompletedAsAgreed
        case shippingCompanyWontShip
        case trackingProofNotEnough
        case transactionAuthorizedByCardholder
        case transactionCancelledAfterAuthorizationDate
        case transactionCancelledBeforeShipmentServiceDate
        case transactionMatchesBuyerSpendingPattern
        case transactionProcessedCorrectly
        case trustedBuyerPayout
        case unusedShippingLabel
        case validProofOfDelivery
        case validProofOfDeliveryWithSignature
        case validProofOfRefund
        case validProofSupportingClaim
        case validReturnDeliveryProof
        case validReturnDeliveryProofWithSignature
        case validShipmentProof
        case valueAffectedSignificantly
        case protectionPolicyApplies
        case snadDelayedFiling
        case fundsTransferredToIncorrectRecipient
        case other(String)
    }
}

extension PayPal.Adjudication {
    public enum DisputeLifeCycleStage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inquiry
        case chargeback
        case preArbitration
        case arbitration
        case other(String)
    }
}
