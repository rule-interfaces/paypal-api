public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BusinessEntity: Hashable, Sendable, JSON.Coded {
        public var businessType: PayPal.BusinessTypeInfo?
        public var businessIndustry: PayPal.BusinessIndustry?
        public var businessIncorporation: PayPal.BusinessEntity.BusinessIncorporation?
        public var names: [PayPal.BusinessNameDetail]?
        public var emails: [PayPal.ReferralEmail]?
        public var website: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var addresses: [PayPal.BusinessAddressDetail]?
        public var phones: [PayPal.BusinessPhoneDetail]?
        public var documents: [PayPal.BusinessDocument]?
        public var beneficialOwners: PayPal.BeneficialOwners?
        public var annualSalesVolumeRange: PayPal.CurrencyRange?
        public var averageMonthlyVolumeRange: PayPal.CurrencyRange?
        public var purposeCode: JSON?
        public var businessDescription: String?

        public init(
            businessType: PayPal.BusinessTypeInfo? = nil,
            businessIndustry: PayPal.BusinessIndustry? = nil,
            businessIncorporation: PayPal.BusinessEntity.BusinessIncorporation? = nil,
            names: [PayPal.BusinessNameDetail]? = nil,
            emails: [PayPal.ReferralEmail]? = nil,
            website: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            addresses: [PayPal.BusinessAddressDetail]? = nil,
            phones: [PayPal.BusinessPhoneDetail]? = nil,
            documents: [PayPal.BusinessDocument]? = nil,
            beneficialOwners: PayPal.BeneficialOwners? = nil,
            annualSalesVolumeRange: PayPal.CurrencyRange? = nil,
            averageMonthlyVolumeRange: PayPal.CurrencyRange? = nil,
            purposeCode: JSON? = nil,
            businessDescription: String? = nil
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
            self.beneficialOwners = beneficialOwners
            self.annualSalesVolumeRange = annualSalesVolumeRange
            self.averageMonthlyVolumeRange = averageMonthlyVolumeRange
            self.purposeCode = purposeCode
            self.businessDescription = businessDescription
        }
    }
}

extension PayPal.BusinessEntity {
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
