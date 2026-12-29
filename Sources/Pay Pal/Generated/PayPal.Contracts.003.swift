import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPalContracts.API.V2.Checkout {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Orders: Orders.Interface, Sendable {
        public protocol Interface {
            var trackers: PayPalContracts.API.V2.Checkout.Orders.Trackers { get }
            var orderUpdateCallback: PayPalContracts.API.V2.Checkout.Orders.OrderUpdateCallback { get }
            func create(
                _ headers: PayPalContracts.API.V2.Checkout.Orders.Request.CreateHeaders,
                _ request: PayPalContracts.API.V2.Checkout.Orders.Request.Create
            ) async throws(PayPal.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, PayPal.Order>
            func get(
                id: String,
                _ query: PayPalContracts.API.V2.Checkout.Orders.Request.GetQuery,
                _ headers: PayPalContracts.API.V2.Checkout.Orders.Request.GetHeaders
            ) async throws(PayPal.Failure) -> PayPal.Order
            func update(id: String, _ headers: PayPalContracts.API.V2.Checkout.Orders.Request.UpdateHeaders, _ request: [PayPal.Patch]) async throws(PayPal.Failure)
            func confirmPaymentSource(
                id: String,
                _ headers: PayPalContracts.API.V2.Checkout.Orders.Request.ConfirmPaymentSourceHeaders,
                _ request: PayPalContracts.API.V2.Checkout.Orders.Request.ConfirmPaymentSource
            ) async throws(PayPal.Failure) -> PayPal.Order
            func authorize(
                id: String,
                _ headers: PayPalContracts.API.V2.Checkout.Orders.Request.AuthorizeHeaders,
                _ request: PayPalContracts.API.V2.Checkout.Orders.Request.Authorize
            ) async throws(PayPal.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, PayPal.OrderAuthorizeResponse>
            func capture(
                id: String,
                _ headers: PayPalContracts.API.V2.Checkout.Orders.Request.CaptureHeaders,
                _ request: PayPalContracts.API.V2.Checkout.Orders.Request.Capture
            ) async throws(PayPal.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, PayPal.Order>
            func track(
                id: String,
                _ headers: PayPalContracts.API.V2.Checkout.Orders.Request.TrackHeaders,
                _ request: PayPalContracts.API.V2.Checkout.Orders.Request.Track
            ) async throws(PayPal.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, PayPal.Order>
        }
    }
}

extension PayPalContracts.API.V2.Checkout.Orders: HTTP.Interface {}

extension PayPalContracts.API.V2.Checkout.Orders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/checkout/orders"
        HTTP.Header.record(PayPalContracts.API.V2.Checkout.Orders.Request.CreateHeaders.self)
        HTTP.Body.json(PayPalContracts.API.V2.Checkout.Orders.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<PayPal.Order.Codec>>, PayPal.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(PayPal.Order.coder)), or: PayPal.Failure.refusal)
    }
}

extension PayPalContracts.API.V2.Checkout.Orders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/checkout/orders"
        \.id
        HTTP.Query.form(PayPalContracts.API.V2.Checkout.Orders.Request.GetQuery.self)
        HTTP.Header.record(PayPalContracts.API.V2.Checkout.Orders.Request.GetHeaders.self)
    }
}

extension PayPalContracts.API.V2.Checkout.Orders.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v2/checkout/orders"
        \.id
        HTTP.Header.record(PayPalContracts.API.V2.Checkout.Orders.Request.UpdateHeaders.self)
        HTTP.Body.json([PayPal.Patch].self)
    }
}

extension PayPalContracts.API.V2.Checkout.Orders.ConfirmPaymentSource: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/checkout/orders"
        \.id
        "confirm-payment-source"
        HTTP.Header.record(PayPalContracts.API.V2.Checkout.Orders.Request.ConfirmPaymentSourceHeaders.self)
        HTTP.Body.json(PayPalContracts.API.V2.Checkout.Orders.Request.ConfirmPaymentSource.self)
    }
}

extension PayPalContracts.API.V2.Checkout.Orders.Authorize: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/checkout/orders"
        \.id
        "authorize"
        HTTP.Header.record(PayPalContracts.API.V2.Checkout.Orders.Request.AuthorizeHeaders.self)
        HTTP.Body.json(PayPalContracts.API.V2.Checkout.Orders.Request.Authorize.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<PayPal.OrderAuthorizeResponse.Codec>>, PayPal.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(PayPal.OrderAuthorizeResponse.coder)), or: PayPal.Failure.refusal)
    }
}

extension PayPalContracts.API.V2.Checkout.Orders.Capture: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/checkout/orders"
        \.id
        "capture"
        HTTP.Header.record(PayPalContracts.API.V2.Checkout.Orders.Request.CaptureHeaders.self)
        HTTP.Body.json(PayPalContracts.API.V2.Checkout.Orders.Request.Capture.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<PayPal.Order.Codec>>, PayPal.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(PayPal.Order.coder)), or: PayPal.Failure.refusal)
    }
}

extension PayPalContracts.API.V2.Checkout.Orders.Track: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/checkout/orders"
        \.id
        "track"
        HTTP.Header.record(PayPalContracts.API.V2.Checkout.Orders.Request.TrackHeaders.self)
        HTTP.Body.json(PayPalContracts.API.V2.Checkout.Orders.Request.Track.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<PayPal.Order.Codec>>, PayPal.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(PayPal.Order.coder)), or: PayPal.Failure.refusal)
    }
}

extension PayPalContracts.API.V2.Checkout.Orders {
    public enum Request {}
}

extension PayPalContracts.API.V2.Checkout.Orders.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var payPalRequestId: String?
        public var payPalPartnerAttributionId: String?
        public var payPalClientMetadataId: String?
        public var prefer: String?
        public var payPalAuthAssertion: String?

        public init(payPalRequestId: String? = nil, payPalPartnerAttributionId: String? = nil, payPalClientMetadataId: String? = nil, prefer: String? = nil, payPalAuthAssertion: String? = nil) {
            self.payPalRequestId = payPalRequestId
            self.payPalPartnerAttributionId = payPalPartnerAttributionId
            self.payPalClientMetadataId = payPalClientMetadataId
            self.prefer = prefer
            self.payPalAuthAssertion = payPalAuthAssertion
        }
    }
}

extension PayPalContracts.API.V2.Checkout.Orders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var intent: PayPalContracts.API.V2.Checkout.Orders.Request.Create.Intent
        public var purchaseUnits: [PayPal.PurchaseUnitRequest]
        public var payer: PayPal.Payer?
        public var paymentSource: PayPal.Indirect<PayPal.PaymentSource>?
        public var applicationContext: PayPal.OrderApplicationContext?

        @inline(never)
        public init(
            intent: PayPalContracts.API.V2.Checkout.Orders.Request.Create.Intent,
            purchaseUnits: [PayPal.PurchaseUnitRequest],
            payer: PayPal.Payer? = nil,
            paymentSource: PayPal.Indirect<PayPal.PaymentSource>? = nil,
            applicationContext: PayPal.OrderApplicationContext? = nil
        ) {
            self.intent = intent
            self.purchaseUnits = purchaseUnits
            self.payer = payer
            self.paymentSource = paymentSource
            self.applicationContext = applicationContext
        }
    }
}

extension PayPalContracts.API.V2.Checkout.Orders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension PayPalContracts.API.V2.Checkout.Orders.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var payPalAuthAssertion: String?

        public init(payPalAuthAssertion: String? = nil) {
            self.payPalAuthAssertion = payPalAuthAssertion
        }
    }
}

extension PayPalContracts.API.V2.Checkout.Orders.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var payPalAuthAssertion: String?

        public init(payPalAuthAssertion: String? = nil) {
            self.payPalAuthAssertion = payPalAuthAssertion
        }
    }
}

extension PayPalContracts.API.V2.Checkout.Orders.Request {
    public struct ConfirmPaymentSourceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var payPalClientMetadataId: String?
        public var payPalAuthAssertion: String?
        public var prefer: String?

        public init(payPalClientMetadataId: String? = nil, payPalAuthAssertion: String? = nil, prefer: String? = nil) {
            self.payPalClientMetadataId = payPalClientMetadataId
            self.payPalAuthAssertion = payPalAuthAssertion
            self.prefer = prefer
        }
    }
}

extension PayPalContracts.API.V2.Checkout.Orders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfirmPaymentSource: Hashable, Sendable, JSON.Coded {
        public var paymentSource: PayPal.Indirect<PayPal.PaymentSource>
        public var applicationContext: PayPal.OrderConfirmApplicationContext?

        public init(paymentSource: PayPal.Indirect<PayPal.PaymentSource>, applicationContext: PayPal.OrderConfirmApplicationContext? = nil) {
            self.paymentSource = paymentSource
            self.applicationContext = applicationContext
        }
    }
}

extension PayPalContracts.API.V2.Checkout.Orders.Request {
    public struct AuthorizeHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var payPalRequestId: String?
        public var prefer: String?
        public var payPalClientMetadataId: String?
        public var payPalAuthAssertion: String?

        public init(payPalRequestId: String? = nil, prefer: String? = nil, payPalClientMetadataId: String? = nil, payPalAuthAssertion: String? = nil) {
            self.payPalRequestId = payPalRequestId
            self.prefer = prefer
            self.payPalClientMetadataId = payPalClientMetadataId
            self.payPalAuthAssertion = payPalAuthAssertion
        }
    }
}

extension PayPalContracts.API.V2.Checkout.Orders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Authorize: Hashable, Sendable, JSON.Coded {
        public var paymentSource: PayPal.Indirect<PayPal.PaymentSource>?

        public init(paymentSource: PayPal.Indirect<PayPal.PaymentSource>? = nil) {
            self.paymentSource = paymentSource
        }
    }
}

extension PayPalContracts.API.V2.Checkout.Orders.Request {
    public struct CaptureHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var payPalRequestId: String?
        public var prefer: String?
        public var payPalClientMetadataId: String?
        public var payPalAuthAssertion: String?

        public init(payPalRequestId: String? = nil, prefer: String? = nil, payPalClientMetadataId: String? = nil, payPalAuthAssertion: String? = nil) {
            self.payPalRequestId = payPalRequestId
            self.prefer = prefer
            self.payPalClientMetadataId = payPalClientMetadataId
            self.payPalAuthAssertion = payPalAuthAssertion
        }
    }
}

extension PayPalContracts.API.V2.Checkout.Orders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Capture: Hashable, Sendable, JSON.Coded {
        public var paymentSource: PayPal.Indirect<PayPalContracts.API.V2.Checkout.Orders.Request.Capture.PaymentSource>?

        public init(paymentSource: PayPal.Indirect<PayPalContracts.API.V2.Checkout.Orders.Request.Capture.PaymentSource>? = nil) {
            self.paymentSource = paymentSource
        }
    }
}

extension PayPalContracts.API.V2.Checkout.Orders.Request {
    public struct TrackHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var payPalAuthAssertion: String?

        public init(payPalAuthAssertion: String? = nil) {
            self.payPalAuthAssertion = payPalAuthAssertion
        }
    }
}

extension PayPalContracts.API.V2.Checkout.Orders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Track: Hashable, Sendable, JSON.Coded {
        public var trackingNumber: String
        public var carrier: String
        public var captureId: String
        public var carrierNameOther: String?
        public var notifyPayer: Bool?
        public var items: [PayPal.TrackerItem]?

        public init(trackingNumber: String, carrier: String, captureId: String, carrierNameOther: String? = nil, notifyPayer: Bool? = nil, items: [PayPal.TrackerItem]? = nil) {
            self.trackingNumber = trackingNumber
            self.carrier = carrier
            self.captureId = captureId
            self.carrierNameOther = carrierNameOther
            self.notifyPayer = notifyPayer
            self.items = items
        }
    }
}

extension PayPalContracts.API.V2.Checkout.Orders.Request.CreateHeaders {
    public static var names: [String] { ["PayPal-Request-Id", "PayPal-Partner-Attribution-Id", "PayPal-Client-Metadata-Id", "Prefer", "PayPal-Auth-Assertion"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            payPalRequestId: values.payPalRequestId,
            payPalPartnerAttributionId: values.payPalPartnerAttributionId,
            payPalClientMetadataId: values.payPalClientMetadataId,
            prefer: values.prefer,
            payPalAuthAssertion: values.payPalAuthAssertion
        )
    }

    public var values: Values {
        .init(
            payPalRequestId: payPalRequestId,
            payPalPartnerAttributionId: payPalPartnerAttributionId,
            payPalClientMetadataId: payPalClientMetadataId,
            prefer: prefer,
            payPalAuthAssertion: payPalAuthAssertion
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension PayPalContracts.API.V2.Checkout.Orders.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("PayPal-Request-Id")
        public var payPalRequestId: String?
        @Named("PayPal-Partner-Attribution-Id")
        public var payPalPartnerAttributionId: String?
        @Named("PayPal-Client-Metadata-Id")
        public var payPalClientMetadataId: String?
        @Named("Prefer")
        public var prefer: String?
        @Named("PayPal-Auth-Assertion")
        public var payPalAuthAssertion: String?

        public init(payPalRequestId: String? = nil, payPalPartnerAttributionId: String? = nil, payPalClientMetadataId: String? = nil, prefer: String? = nil, payPalAuthAssertion: String? = nil) {
            self.payPalRequestId = payPalRequestId
            self.payPalPartnerAttributionId = payPalPartnerAttributionId
            self.payPalClientMetadataId = payPalClientMetadataId
            self.prefer = prefer
            self.payPalAuthAssertion = payPalAuthAssertion
        }
    }
}

extension PayPalContracts.API.V2.Checkout.Orders.Request.Create.Intent {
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

extension PayPalContracts.API.V2.Checkout.Orders.Request.Create {
    public enum Intent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case capture
        case authorize
        case other(String)
    }
}

extension PayPalContracts.API.V2.Checkout.Orders.Request.GetHeaders {
    public static var names: [String] { ["PayPal-Auth-Assertion"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(payPalAuthAssertion: values.payPalAuthAssertion)
    }

    public var values: Values { .init(payPalAuthAssertion: payPalAuthAssertion) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension PayPalContracts.API.V2.Checkout.Orders.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("PayPal-Auth-Assertion")
        public var payPalAuthAssertion: String?

        public init(payPalAuthAssertion: String? = nil) {
            self.payPalAuthAssertion = payPalAuthAssertion
        }
    }
}

extension PayPalContracts.API.V2.Checkout.Orders.Request.UpdateHeaders {
    public static var names: [String] { ["PayPal-Auth-Assertion"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(payPalAuthAssertion: values.payPalAuthAssertion)
    }

    public var values: Values { .init(payPalAuthAssertion: payPalAuthAssertion) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension PayPalContracts.API.V2.Checkout.Orders.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("PayPal-Auth-Assertion")
        public var payPalAuthAssertion: String?

        public init(payPalAuthAssertion: String? = nil) {
            self.payPalAuthAssertion = payPalAuthAssertion
        }
    }
}

extension PayPalContracts.API.V2.Checkout.Orders.Request.ConfirmPaymentSourceHeaders {
    public static var names: [String] { ["PayPal-Client-Metadata-Id", "PayPal-Auth-Assertion", "Prefer"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(payPalClientMetadataId: values.payPalClientMetadataId, payPalAuthAssertion: values.payPalAuthAssertion, prefer: values.prefer)
    }

    public var values: Values { .init(payPalClientMetadataId: payPalClientMetadataId, payPalAuthAssertion: payPalAuthAssertion, prefer: prefer) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension PayPalContracts.API.V2.Checkout.Orders.Request.ConfirmPaymentSourceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("PayPal-Client-Metadata-Id")
        public var payPalClientMetadataId: String?
        @Named("PayPal-Auth-Assertion")
        public var payPalAuthAssertion: String?
        @Named("Prefer")
        public var prefer: String?

        public init(payPalClientMetadataId: String? = nil, payPalAuthAssertion: String? = nil, prefer: String? = nil) {
            self.payPalClientMetadataId = payPalClientMetadataId
            self.payPalAuthAssertion = payPalAuthAssertion
            self.prefer = prefer
        }
    }
}

extension PayPalContracts.API.V2.Checkout.Orders.Request.AuthorizeHeaders {
    public static var names: [String] { ["PayPal-Request-Id", "Prefer", "PayPal-Client-Metadata-Id", "PayPal-Auth-Assertion"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(payPalRequestId: values.payPalRequestId, prefer: values.prefer, payPalClientMetadataId: values.payPalClientMetadataId, payPalAuthAssertion: values.payPalAuthAssertion)
    }

    public var values: Values { .init(payPalRequestId: payPalRequestId, prefer: prefer, payPalClientMetadataId: payPalClientMetadataId, payPalAuthAssertion: payPalAuthAssertion) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension PayPalContracts.API.V2.Checkout.Orders.Request.AuthorizeHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("PayPal-Request-Id")
        public var payPalRequestId: String?
        @Named("Prefer")
        public var prefer: String?
        @Named("PayPal-Client-Metadata-Id")
        public var payPalClientMetadataId: String?
        @Named("PayPal-Auth-Assertion")
        public var payPalAuthAssertion: String?

        public init(payPalRequestId: String? = nil, prefer: String? = nil, payPalClientMetadataId: String? = nil, payPalAuthAssertion: String? = nil) {
            self.payPalRequestId = payPalRequestId
            self.prefer = prefer
            self.payPalClientMetadataId = payPalClientMetadataId
            self.payPalAuthAssertion = payPalAuthAssertion
        }
    }
}

extension PayPalContracts.API.V2.Checkout.Orders.Request.CaptureHeaders {
    public static var names: [String] { ["PayPal-Request-Id", "Prefer", "PayPal-Client-Metadata-Id", "PayPal-Auth-Assertion"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(payPalRequestId: values.payPalRequestId, prefer: values.prefer, payPalClientMetadataId: values.payPalClientMetadataId, payPalAuthAssertion: values.payPalAuthAssertion)
    }

    public var values: Values { .init(payPalRequestId: payPalRequestId, prefer: prefer, payPalClientMetadataId: payPalClientMetadataId, payPalAuthAssertion: payPalAuthAssertion) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension PayPalContracts.API.V2.Checkout.Orders.Request.CaptureHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("PayPal-Request-Id")
        public var payPalRequestId: String?
        @Named("Prefer")
        public var prefer: String?
        @Named("PayPal-Client-Metadata-Id")
        public var payPalClientMetadataId: String?
        @Named("PayPal-Auth-Assertion")
        public var payPalAuthAssertion: String?

        public init(payPalRequestId: String? = nil, prefer: String? = nil, payPalClientMetadataId: String? = nil, payPalAuthAssertion: String? = nil) {
            self.payPalRequestId = payPalRequestId
            self.prefer = prefer
            self.payPalClientMetadataId = payPalClientMetadataId
            self.payPalAuthAssertion = payPalAuthAssertion
        }
    }
}

extension PayPalContracts.API.V2.Checkout.Orders.Request.Capture {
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

extension PayPalContracts.API.V2.Checkout.Orders.Request.TrackHeaders {
    public static var names: [String] { ["PayPal-Auth-Assertion"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(payPalAuthAssertion: values.payPalAuthAssertion)
    }

    public var values: Values { .init(payPalAuthAssertion: payPalAuthAssertion) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension PayPalContracts.API.V2.Checkout.Orders.Request.TrackHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("PayPal-Auth-Assertion")
        public var payPalAuthAssertion: String?

        public init(payPalAuthAssertion: String? = nil) {
            self.payPalAuthAssertion = payPalAuthAssertion
        }
    }
}
