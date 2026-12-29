public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderAuthorizeResponse: Hashable, Sendable, JSON.Coded {
        public var createTime: String?
        public var updateTime: String?
        public var id: String?
        public var paymentSource: PayPal.Indirect<PayPal.OrderAuthorizeResponse.PaymentSource>?
        public var intent: PayPal.OrderAuthorizeResponse.Intent?
        public var payer: PayPal.Payer?
        public var purchaseUnits: [PayPal.PurchaseUnit]?
        public var status: PayPal.OrderAuthorizeResponse.Status?
        public var links: [PayPal.RequestLink]?

        @inline(never)
        public init(
            createTime: String? = nil,
            updateTime: String? = nil,
            id: String? = nil,
            paymentSource: PayPal.Indirect<PayPal.OrderAuthorizeResponse.PaymentSource>? = nil,
            intent: PayPal.OrderAuthorizeResponse.Intent? = nil,
            payer: PayPal.Payer? = nil,
            purchaseUnits: [PayPal.PurchaseUnit]? = nil,
            status: PayPal.OrderAuthorizeResponse.Status? = nil,
            links: [PayPal.RequestLink]? = nil
        ) {
            self.createTime = createTime
            self.updateTime = updateTime
            self.id = id
            self.paymentSource = paymentSource
            self.intent = intent
            self.payer = payer
            self.purchaseUnits = purchaseUnits
            self.status = status
            self.links = links
        }
    }
}

extension PayPal.OrderAuthorizeResponse.Intent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CAPTURE": .capture
            case "AUTHORIZE": .authorize
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .capture: "CAPTURE"
        case .authorize: "AUTHORIZE"
        case .other(let value): value
        }
    }
}

extension PayPal.OrderAuthorizeResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CREATED": .created
            case "SAVED": .saved
            case "APPROVED": .approved
            case "VOIDED": .voided
            case "COMPLETED": .completed
            case "PAYER_ACTION_REQUIRED": .payerActionRequired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .created: "CREATED"
        case .saved: "SAVED"
        case .approved: "APPROVED"
        case .voided: "VOIDED"
        case .completed: "COMPLETED"
        case .payerActionRequired: "PAYER_ACTION_REQUIRED"
        case .other(let value): value
        }
    }
}

extension PayPal.OrderAuthorizeResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentSource: Hashable, Sendable, JSON.Coded {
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

extension PayPal.OrderAuthorizeResponse {
    public enum Intent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case capture
        case authorize
        case other(String)
    }
}

extension PayPal.OrderAuthorizeResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case saved
        case approved
        case voided
        case completed
        case payerActionRequired
        case other(String)
    }
}
