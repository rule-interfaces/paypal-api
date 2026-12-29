public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayoutApplicationContext: Hashable, Sendable, JSON.Coded {
        public var socialFeedPrivacy: String?
        public var hollerUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var logoUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(socialFeedPrivacy: String? = nil, hollerUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, logoUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.socialFeedPrivacy = socialFeedPrivacy
            self.hollerUrl = hollerUrl
            self.logoUrl = logoUrl
        }
    }
}
