public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPalContracts.API.V1.Billing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subscriptions: Subscriptions.Interface, Sendable {
        public protocol Interface {
            var transactions: PayPalContracts.API.V1.Billing.Subscriptions.Transactions { get }
            func create(
                _ headers: PayPalContracts.API.V1.Billing.Subscriptions.Request.CreateHeaders,
                _ request: PayPalContracts.API.V1.Billing.Subscriptions.Request.Create
            ) async throws(PayPal.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, PayPal.Subscription>
            func get(id: String, _ query: PayPalContracts.API.V1.Billing.Subscriptions.Request.GetQuery) async throws(PayPal.Failure) -> PayPal.Subscription
            func update(id: String, _ request: [PayPal.Patch]) async throws(PayPal.Failure)
            func revise(id: String, _ request: PayPalContracts.API.V1.Billing.Subscriptions.Request.Revise) async throws(PayPal.Failure) -> PayPal.SubscriptionReviseResponse
            func suspend(id: String, _ request: PayPalContracts.API.V1.Billing.Subscriptions.Request.Suspend) async throws(PayPal.Failure)
            func cancel(id: String, _ request: PayPalContracts.API.V1.Billing.Subscriptions.Request.Cancel) async throws(PayPal.Failure)
            func activate(id: String, _ request: PayPalContracts.API.V1.Billing.Subscriptions.Request.Activate) async throws(PayPal.Failure)
            func capture(
                id: String,
                _ headers: PayPalContracts.API.V1.Billing.Subscriptions.Request.CaptureHeaders,
                _ request: PayPalContracts.API.V1.Billing.Subscriptions.Request.Capture
            ) async throws(PayPal.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, PayPalContracts.API.V1.Billing.Subscriptions.Reply.CaptureReply>
        }
    }
}

extension PayPalContracts.API.V1.Billing.Subscriptions: HTTP.Interface {}

extension PayPalContracts.API.V1.Billing.Subscriptions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/billing/subscriptions"
        HTTP.Header.record(PayPalContracts.API.V1.Billing.Subscriptions.Request.CreateHeaders.self)
        HTTP.Body.json(PayPalContracts.API.V1.Billing.Subscriptions.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<PayPal.Subscription.Codec>>, PayPal.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(PayPal.Subscription.coder)), or: PayPal.Failure.refusal)
    }
}

extension PayPalContracts.API.V1.Billing.Subscriptions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/billing/subscriptions"
        \.id
        HTTP.Query.form(PayPalContracts.API.V1.Billing.Subscriptions.Request.GetQuery.self)
    }
}

extension PayPalContracts.API.V1.Billing.Subscriptions.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/billing/subscriptions"
        \.id
        HTTP.Body.json([PayPal.Patch].self)
    }
}

extension PayPalContracts.API.V1.Billing.Subscriptions.Revise: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/billing/subscriptions"
        \.id
        "revise"
        HTTP.Body.json(PayPalContracts.API.V1.Billing.Subscriptions.Request.Revise.self)
    }
}

extension PayPalContracts.API.V1.Billing.Subscriptions.Suspend: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/billing/subscriptions"
        \.id
        "suspend"
        HTTP.Body.json(PayPalContracts.API.V1.Billing.Subscriptions.Request.Suspend.self)
    }
}

extension PayPalContracts.API.V1.Billing.Subscriptions.Cancel: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/billing/subscriptions"
        \.id
        "cancel"
        HTTP.Body.json(PayPalContracts.API.V1.Billing.Subscriptions.Request.Cancel.self)
    }
}

extension PayPalContracts.API.V1.Billing.Subscriptions.Activate: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/billing/subscriptions"
        \.id
        "activate"
        HTTP.Body.json(PayPalContracts.API.V1.Billing.Subscriptions.Request.Activate.self)
    }
}

extension PayPalContracts.API.V1.Billing.Subscriptions.Capture: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/billing/subscriptions"
        \.id
        "capture"
        HTTP.Header.record(PayPalContracts.API.V1.Billing.Subscriptions.Request.CaptureHeaders.self)
        HTTP.Body.json(PayPalContracts.API.V1.Billing.Subscriptions.Request.Capture.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Cases<PayPalContracts.API.V1.Billing.Subscriptions.Reply.CaptureReply>>, PayPal.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), PayPalContracts.API.V1.Billing.Subscriptions.Reply.CaptureReply.coder), or: PayPal.Failure.refusal)
    }
}

extension PayPalContracts.API.V1.Billing.Subscriptions {
    public enum Request {}
}

extension PayPalContracts.API.V1.Billing.Subscriptions.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var prefer: String?
        public var payPalRequestId: String?

        public init(prefer: String? = nil, payPalRequestId: String? = nil) {
            self.prefer = prefer
            self.payPalRequestId = payPalRequestId
        }
    }
}

extension PayPalContracts.API.V1.Billing.Subscriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var planId: String
        public var startTime: String?
        public var quantity: String?
        public var shippingAmount: PayPal.Money?
        public var subscriber: PayPal.SubscriberRequest?
        public var autoRenewal: Bool?
        public var applicationContext: PayPal.ApplicationContext?
        public var customId: String?
        public var plan: PayPal.PlanOverride?
        public var merchantInventory: JSON?

        @inline(never)
        public init(
            planId: String,
            startTime: String? = nil,
            quantity: String? = nil,
            shippingAmount: PayPal.Money? = nil,
            subscriber: PayPal.SubscriberRequest? = nil,
            autoRenewal: Bool? = nil,
            applicationContext: PayPal.ApplicationContext? = nil,
            customId: String? = nil,
            plan: PayPal.PlanOverride? = nil,
            merchantInventory: JSON? = nil
        ) {
            self.planId = planId
            self.startTime = startTime
            self.quantity = quantity
            self.shippingAmount = shippingAmount
            self.subscriber = subscriber
            self.autoRenewal = autoRenewal
            self.applicationContext = applicationContext
            self.customId = customId
            self.plan = plan
            self.merchantInventory = merchantInventory
        }
    }
}

extension PayPalContracts.API.V1.Billing.Subscriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension PayPalContracts.API.V1.Billing.Subscriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Revise: Hashable, Sendable, JSON.Coded {
        public var planId: String?
        public var quantity: String?
        public var shippingAmount: PayPal.Money?
        public var shippingAddress: PayPal.SubscriptionShippingDetail?
        public var applicationContext: PayPalContracts.API.V1.Billing.Subscriptions.Request.Revise.ApplicationContext?
        public var plan: PayPal.PlanOverride?

        public init(
            planId: String? = nil,
            quantity: String? = nil,
            shippingAmount: PayPal.Money? = nil,
            shippingAddress: PayPal.SubscriptionShippingDetail? = nil,
            applicationContext: PayPalContracts.API.V1.Billing.Subscriptions.Request.Revise.ApplicationContext? = nil,
            plan: PayPal.PlanOverride? = nil
        ) {
            self.planId = planId
            self.quantity = quantity
            self.shippingAmount = shippingAmount
            self.shippingAddress = shippingAddress
            self.applicationContext = applicationContext
            self.plan = plan
        }
    }
}

extension PayPalContracts.API.V1.Billing.Subscriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Suspend: Hashable, Sendable, JSON.Coded {
        public var reason: String

        public init(reason: String) {
            self.reason = reason
        }
    }
}

extension PayPalContracts.API.V1.Billing.Subscriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cancel: Hashable, Sendable, JSON.Coded {
        public var reason: String

        public init(reason: String) {
            self.reason = reason
        }
    }
}

extension PayPalContracts.API.V1.Billing.Subscriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Activate: Hashable, Sendable, JSON.Coded {
        public var reason: String?

        public init(reason: String? = nil) {
            self.reason = reason
        }
    }
}

extension PayPalContracts.API.V1.Billing.Subscriptions.Request {
    public struct CaptureHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var payPalRequestId: String?

        public init(payPalRequestId: String? = nil) {
            self.payPalRequestId = payPalRequestId
        }
    }
}

extension PayPalContracts.API.V1.Billing.Subscriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Capture: Hashable, Sendable, JSON.Coded {
        public var note: String
        public let captureType: PayPalContracts.API.V1.Billing.Subscriptions.Request.Capture.CaptureType
        public var amount: PayPal.Money

        public init(note: String, amount: PayPal.Money) {
            self.note = note
            self.amount = amount
            self.captureType = .outstandingBalance
        }

        private init(note: String, captureType: PayPalContracts.API.V1.Billing.Subscriptions.Request.Capture.CaptureType, amount: PayPal.Money) {
            self.note = note
            self.captureType = captureType
            self.amount = amount
        }
    }
}

extension PayPalContracts.API.V1.Billing.Subscriptions {
    public enum Reply {}
}

extension PayPalContracts.API.V1.Billing.Subscriptions.Reply {
    public enum CaptureReply: Hashable, Sendable {
        case ok(PayPal.Transaction)
        case accepted
    }
}

extension PayPalContracts.API.V1.Billing.Subscriptions.Request.CreateHeaders {
    public static var names: [String] { ["Prefer", "PayPal-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(prefer: values.prefer, payPalRequestId: values.payPalRequestId)
    }

    public var values: Values { .init(prefer: prefer, payPalRequestId: payPalRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension PayPalContracts.API.V1.Billing.Subscriptions.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Prefer")
        public var prefer: String?
        @Named("PayPal-Request-Id")
        public var payPalRequestId: String?

        public init(prefer: String? = nil, payPalRequestId: String? = nil) {
            self.prefer = prefer
            self.payPalRequestId = payPalRequestId
        }
    }
}

extension PayPalContracts.API.V1.Billing.Subscriptions.Request.Revise.ApplicationContext.ShippingPreference {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GET_FROM_FILE": .getFromFile
            case "NO_SHIPPING": .noShipping
            case "SET_PROVIDED_ADDRESS": .setProvidedAddress
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .getFromFile: "GET_FROM_FILE"
        case .noShipping: "NO_SHIPPING"
        case .setProvidedAddress: "SET_PROVIDED_ADDRESS"
        case .other(let value): value
        }
    }
}

extension PayPalContracts.API.V1.Billing.Subscriptions.Request.Revise.ApplicationContext.PaymentMethod.PayeePreferred {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UNRESTRICTED": .unrestricted
            case "IMMEDIATE_PAYMENT_REQUIRED": .immediatePaymentRequired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unrestricted: "UNRESTRICTED"
        case .immediatePaymentRequired: "IMMEDIATE_PAYMENT_REQUIRED"
        case .other(let value): value
        }
    }
}

extension PayPalContracts.API.V1.Billing.Subscriptions.Request.Revise.ApplicationContext.PaymentMethod {
    public enum PayeePreferred: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unrestricted
        case immediatePaymentRequired
        case other(String)
    }
}

extension PayPalContracts.API.V1.Billing.Subscriptions.Request.Revise.ApplicationContext {
    public enum ShippingPreference: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case getFromFile
        case noShipping
        case setProvidedAddress
        case other(String)
    }
}

extension PayPalContracts.API.V1.Billing.Subscriptions.Request.Revise.ApplicationContext {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethod: Hashable, Sendable, JSON.Coded {
        public var payeePreferred: PayPalContracts.API.V1.Billing.Subscriptions.Request.Revise.ApplicationContext.PaymentMethod.PayeePreferred?

        public init(payeePreferred: PayPalContracts.API.V1.Billing.Subscriptions.Request.Revise.ApplicationContext.PaymentMethod.PayeePreferred? = nil) {
            self.payeePreferred = payeePreferred
        }
    }
}

extension PayPalContracts.API.V1.Billing.Subscriptions.Request.Revise {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationContext: Hashable, Sendable, JSON.Coded {
        public var returnUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var cancelUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var brandName: String?
        public var locale: String?
        public var shippingPreference: PayPalContracts.API.V1.Billing.Subscriptions.Request.Revise.ApplicationContext.ShippingPreference?
        public var paymentMethod: PayPalContracts.API.V1.Billing.Subscriptions.Request.Revise.ApplicationContext.PaymentMethod?

        public init(
            returnUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            cancelUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            brandName: String? = nil,
            locale: String? = nil,
            shippingPreference: PayPalContracts.API.V1.Billing.Subscriptions.Request.Revise.ApplicationContext.ShippingPreference? = nil,
            paymentMethod: PayPalContracts.API.V1.Billing.Subscriptions.Request.Revise.ApplicationContext.PaymentMethod? = nil
        ) {
            self.returnUrl = returnUrl
            self.cancelUrl = cancelUrl
            self.brandName = brandName
            self.locale = locale
            self.shippingPreference = shippingPreference
            self.paymentMethod = paymentMethod
        }
    }
}

extension PayPalContracts.API.V1.Billing.Subscriptions.Request.CaptureHeaders {
    public static var names: [String] { ["PayPal-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(payPalRequestId: values.payPalRequestId)
    }

    public var values: Values { .init(payPalRequestId: payPalRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension PayPalContracts.API.V1.Billing.Subscriptions.Request.CaptureHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("PayPal-Request-Id")
        public var payPalRequestId: String?

        public init(payPalRequestId: String? = nil) {
            self.payPalRequestId = payPalRequestId
        }
    }
}

extension PayPalContracts.API.V1.Billing.Subscriptions.Request.Capture.CaptureType {
    public var description: String { rawValue }
}

extension PayPalContracts.API.V1.Billing.Subscriptions.Request.Capture {
    public enum CaptureType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case outstandingBalance = "OUTSTANDING_BALANCE"
    }
}

extension PayPalContracts.API.V1.Billing.Subscriptions.Reply.CaptureReply {
    static var coder: HTTP.Reply.Cases<PayPalContracts.API.V1.Billing.Subscriptions.Reply.CaptureReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok(try HTTP.Reply.JSON(PayPal.Transaction.coder).parse(&reply))
                case 202: .accepted
                default: throw .malformed
                }
            },
            writing: { (value: PayPalContracts.API.V1.Billing.Subscriptions.Reply.CaptureReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok(let value), 200): try HTTP.Reply.JSON(PayPal.Transaction.coder).serialize(value, into: &reply)
                case (.accepted, 202): break
                default: throw .unprintable
                }
            }
        )
    }
}
