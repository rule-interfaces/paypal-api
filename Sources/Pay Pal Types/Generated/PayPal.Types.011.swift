public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplePayRequest: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var emailAddress: String?
        public var phoneNumber: PayPal.PhoneNumberWithoutCountryCode?
        public var decryptedToken: PayPal.ApplePayDecryptedTokenData?
        public var storedCredential: PayPal.CardStoredCredential?
        public var vaultId: String?
        public var attributes: PayPal.ApplePayAttributes?
        public var experienceContext: PayPal.ApplePayExperienceContext?

        @inline(never)
        public init(
            id: String? = nil,
            name: String? = nil,
            emailAddress: String? = nil,
            phoneNumber: PayPal.PhoneNumberWithoutCountryCode? = nil,
            decryptedToken: PayPal.ApplePayDecryptedTokenData? = nil,
            storedCredential: PayPal.CardStoredCredential? = nil,
            vaultId: String? = nil,
            attributes: PayPal.ApplePayAttributes? = nil,
            experienceContext: PayPal.ApplePayExperienceContext? = nil
        ) {
            self.id = id
            self.name = name
            self.emailAddress = emailAddress
            self.phoneNumber = phoneNumber
            self.decryptedToken = decryptedToken
            self.storedCredential = storedCredential
            self.vaultId = vaultId
            self.attributes = attributes
            self.experienceContext = experienceContext
        }
    }
}
