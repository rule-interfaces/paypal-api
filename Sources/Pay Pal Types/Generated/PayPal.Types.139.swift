public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndividualBeneficialOwner: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var names: [PayPal.PersonName]?
        public var citizenship: String?
        public var addresses: [PayPal.PersonAddressDetail]?
        public var phones: [PayPal.PersonPhoneDetail]?
        public var birthDetails: PayPal.BirthDetails?
        public var documents: [PayPal.PersonDocument]?
        public var percentageOfOwnership: String?

        public init(
            id: String? = nil,
            names: [PayPal.PersonName]? = nil,
            citizenship: String? = nil,
            addresses: [PayPal.PersonAddressDetail]? = nil,
            phones: [PayPal.PersonPhoneDetail]? = nil,
            birthDetails: PayPal.BirthDetails? = nil,
            documents: [PayPal.PersonDocument]? = nil,
            percentageOfOwnership: String? = nil
        ) {
            self.id = id
            self.names = names
            self.citizenship = citizenship
            self.addresses = addresses
            self.phones = phones
            self.birthDetails = birthDetails
            self.documents = documents
            self.percentageOfOwnership = percentageOfOwnership
        }
    }
}
