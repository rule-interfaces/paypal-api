public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Templates: Hashable, Sendable, JSON.Coded {
        public var addresses: [PayPal.InvoicingAddressPortable]?
        public var emails: String?
        public var phones: [PayPal.PhoneDetail]?
        public var templates: [PayPal.Template]?
        public var links: [PayPal.VaultLinkDescription]?

        public init(
            addresses: [PayPal.InvoicingAddressPortable]? = nil,
            emails: String? = nil,
            phones: [PayPal.PhoneDetail]? = nil,
            templates: [PayPal.Template]? = nil,
            links: [PayPal.VaultLinkDescription]? = nil
        ) {
            self.addresses = addresses
            self.emails = emails
            self.phones = phones
            self.templates = templates
            self.links = links
        }
    }
}
