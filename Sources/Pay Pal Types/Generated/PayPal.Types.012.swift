public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VenmoWalletRequest: Hashable, Sendable, JSON.Coded {
        public var vaultId: String?
        public var emailAddress: String?
        public var experienceContext: PayPal.VenmoWalletExperienceContext?
        public var attributes: PayPal.VenmoWalletAttributes?

        public init(vaultId: String? = nil, emailAddress: String? = nil, experienceContext: PayPal.VenmoWalletExperienceContext? = nil, attributes: PayPal.VenmoWalletAttributes? = nil) {
            self.vaultId = vaultId
            self.emailAddress = emailAddress
            self.experienceContext = experienceContext
            self.attributes = attributes
        }
    }
}
