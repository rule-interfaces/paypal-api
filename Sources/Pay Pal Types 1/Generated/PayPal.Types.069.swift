public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperienceContextBaseWithoutBrandShipping: Hashable, Sendable, JSON.Coded {
        public var returnUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var cancelUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var locale: String?

        public init(returnUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>, cancelUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>, locale: String? = nil) {
            self.returnUrl = returnUrl
            self.cancelUrl = cancelUrl
            self.locale = locale
        }
    }
}
