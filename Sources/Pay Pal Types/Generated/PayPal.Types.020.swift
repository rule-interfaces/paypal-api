public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoicerInfo: Hashable, Sendable, JSON.Coded {
        public var businessName: String?
        public var name: PayPal.InvoicingName?
        public var address: PayPal.InvoicingAddressPortable?
        public var emailAddress: String?
        public var phones: [PayPal.PhoneDetail]?
        public var website: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var taxId: String?
        public var additionalNotes: String?
        public var logoUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            businessName: String? = nil,
            name: PayPal.InvoicingName? = nil,
            address: PayPal.InvoicingAddressPortable? = nil,
            emailAddress: String? = nil,
            phones: [PayPal.PhoneDetail]? = nil,
            website: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            taxId: String? = nil,
            additionalNotes: String? = nil,
            logoUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.businessName = businessName
            self.name = name
            self.address = address
            self.emailAddress = emailAddress
            self.phones = phones
            self.website = website
            self.taxId = taxId
            self.additionalNotes = additionalNotes
            self.logoUrl = logoUrl
        }
    }
}
