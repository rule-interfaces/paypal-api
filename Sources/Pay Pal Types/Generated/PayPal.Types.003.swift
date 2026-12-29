public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentSource: Hashable, Sendable, JSON.Coded {
        public var card: PayPal.CardRequest?
        public var token: PayPal.Token?
        public var paypal: PayPal.PaypalWallet?
        public var bancontact: PayPal.BancontactRequest?
        public var blik: PayPal.BlikRequest?
        public var eps: PayPal.EpsRequest?
        public var giropay: PayPal.GiropayRequest?
        public var ideal: PayPal.IdealRequest?
        public var mybank: PayPal.MybankRequest?
        public var p24: PayPal.P24Request?
        public var sofort: PayPal.SofortRequest?
        public var trustly: PayPal.TrustlyRequest?
        public var applePay: PayPal.ApplePayRequest?
        public var googlePay: PayPal.GooglePayRequest?
        public var venmo: PayPal.VenmoWalletRequest?
        public var crypto: PayPal.CryptoRequest?

        @inline(never)
        public init(
            card: PayPal.CardRequest? = nil,
            token: PayPal.Token? = nil,
            paypal: PayPal.PaypalWallet? = nil,
            bancontact: PayPal.BancontactRequest? = nil,
            blik: PayPal.BlikRequest? = nil,
            eps: PayPal.EpsRequest? = nil,
            giropay: PayPal.GiropayRequest? = nil,
            ideal: PayPal.IdealRequest? = nil,
            mybank: PayPal.MybankRequest? = nil,
            p24: PayPal.P24Request? = nil,
            sofort: PayPal.SofortRequest? = nil,
            trustly: PayPal.TrustlyRequest? = nil,
            applePay: PayPal.ApplePayRequest? = nil,
            googlePay: PayPal.GooglePayRequest? = nil,
            venmo: PayPal.VenmoWalletRequest? = nil,
            crypto: PayPal.CryptoRequest? = nil
        ) {
            self.card = card
            self.token = token
            self.paypal = paypal
            self.bancontact = bancontact
            self.blik = blik
            self.eps = eps
            self.giropay = giropay
            self.ideal = ideal
            self.mybank = mybank
            self.p24 = p24
            self.sofort = sofort
            self.trustly = trustly
            self.applePay = applePay
            self.googlePay = googlePay
            self.venmo = venmo
            self.crypto = crypto
        }
    }
}
