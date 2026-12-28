public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingAgreement: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var billingExperiencePreference: PayPal.BillingExperiencePreference?
        public var merchantCustomData: String?
        public var approvalUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var ecToken: String?

        public init(
            description: String? = nil,
            billingExperiencePreference: PayPal.BillingExperiencePreference? = nil,
            merchantCustomData: String? = nil,
            approvalUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            ecToken: String? = nil
        ) {
            self.description = description
            self.billingExperiencePreference = billingExperiencePreference
            self.merchantCustomData = merchantCustomData
            self.approvalUrl = approvalUrl
            self.ecToken = ecToken
        }
    }
}
