public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BusinessBeneficialOwner: Hashable, Sendable, JSON.Coded {
        public var businessType: PayPal.BusinessTypeInfo?
        public var businessIndustry: PayPal.BusinessIndustry?
        public var businessIncorporation: PayPal.BusinessBeneficialOwner.BusinessIncorporation?
        public var names: [PayPal.BusinessNameDetail]?
        public var emails: [PayPal.ReferralEmail]?
        public var website: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var addresses: [PayPal.BusinessAddressDetail]?
        public var phones: [PayPal.BusinessPhoneDetail]?
        public var documents: [PayPal.BusinessDocument]?
        public var percentageOfOwnership: String?

        public init(
            businessType: PayPal.BusinessTypeInfo? = nil,
            businessIndustry: PayPal.BusinessIndustry? = nil,
            businessIncorporation: PayPal.BusinessBeneficialOwner.BusinessIncorporation? = nil,
            names: [PayPal.BusinessNameDetail]? = nil,
            emails: [PayPal.ReferralEmail]? = nil,
            website: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            addresses: [PayPal.BusinessAddressDetail]? = nil,
            phones: [PayPal.BusinessPhoneDetail]? = nil,
            documents: [PayPal.BusinessDocument]? = nil,
            percentageOfOwnership: String? = nil
        ) {
            self.businessType = businessType
            self.businessIndustry = businessIndustry
            self.businessIncorporation = businessIncorporation
            self.names = names
            self.emails = emails
            self.website = website
            self.addresses = addresses
            self.phones = phones
            self.documents = documents
            self.percentageOfOwnership = percentageOfOwnership
        }
    }
}

extension PayPal.BusinessBeneficialOwner {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BusinessIncorporation: Hashable, Sendable, JSON.Coded {
        public var incorporationCountryCode: String?
        public var incorporationDate: String?

        public init(incorporationCountryCode: String? = nil, incorporationDate: String? = nil) {
            self.incorporationCountryCode = incorporationCountryCode
            self.incorporationDate = incorporationDate
        }
    }
}
