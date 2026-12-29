public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentSourceResponse: Hashable, Sendable, JSON.Coded {
        public var card: PayPal.CardResponse?
        public var paypal: PayPal.PaypalWalletResponse?
        public var bancontact: PayPal.Bancontact?
        public var blik: PayPal.Blik?
        public var eps: PayPal.Eps?
        public var giropay: PayPal.Giropay?
        public var ideal: PayPal.Ideal?
        public var mybank: PayPal.Mybank?
        public var p24: PayPal.P24?
        public var sofort: PayPal.Sofort?
        public var trustly: PayPal.Trustly?
        public var applePay: PayPal.ApplePay?
        public var googlePay: PayPal.GooglePay?
        public var venmo: PayPal.VenmoWalletResponse?
        public var crypto: PayPal.Crypto?

        @inline(never)
        public init(
            card: PayPal.CardResponse? = nil,
            paypal: PayPal.PaypalWalletResponse? = nil,
            bancontact: PayPal.Bancontact? = nil,
            blik: PayPal.Blik? = nil,
            eps: PayPal.Eps? = nil,
            giropay: PayPal.Giropay? = nil,
            ideal: PayPal.Ideal? = nil,
            mybank: PayPal.Mybank? = nil,
            p24: PayPal.P24? = nil,
            sofort: PayPal.Sofort? = nil,
            trustly: PayPal.Trustly? = nil,
            applePay: PayPal.ApplePay? = nil,
            googlePay: PayPal.GooglePay? = nil,
            venmo: PayPal.VenmoWalletResponse? = nil,
            crypto: PayPal.Crypto? = nil
        ) {
            self.card = card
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
