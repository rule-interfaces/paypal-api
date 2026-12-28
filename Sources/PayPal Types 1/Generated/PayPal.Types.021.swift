public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PartnerConfigOverride: Hashable, Sendable, JSON.Coded {
        public var returnUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var returnUrlDescription: String?
        public var showAddCreditCard: Bool?

        public init(returnUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, returnUrlDescription: String? = nil, showAddCreditCard: Bool? = nil) {
            self.returnUrl = returnUrl
            self.returnUrlDescription = returnUrlDescription
            self.showAddCreditCard = showAddCreditCard
        }
    }
}
