public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderConfirmApplicationContext: Hashable, Sendable, JSON.Coded {
        public var brandName: String?
        public var locale: String?
        public var returnUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var cancelUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var storedPaymentSource: PayPal.StoredPaymentSource?

        public init(
            brandName: String? = nil,
            locale: String? = nil,
            returnUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            cancelUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            storedPaymentSource: PayPal.StoredPaymentSource? = nil
        ) {
            self.brandName = brandName
            self.locale = locale
            self.returnUrl = returnUrl
            self.cancelUrl = cancelUrl
            self.storedPaymentSource = storedPaymentSource
        }
    }
}
