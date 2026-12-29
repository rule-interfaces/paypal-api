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

extension PayPalContracts.API.V1.Billing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Plans: Plans.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: PayPalContracts.API.V1.Billing.Plans.Request.ListQuery,
                _ headers: PayPalContracts.API.V1.Billing.Plans.Request.ListHeaders
            ) async throws(PayPal.Failure) -> PayPal.PlanCollection
            func create(
                _ headers: PayPalContracts.API.V1.Billing.Plans.Request.CreateHeaders,
                _ request: PayPalContracts.API.V1.Billing.Plans.Request.Create
            ) async throws(PayPal.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, PayPal.SubscriptionPlan>
            func get(id: String) async throws(PayPal.Failure) -> PayPal.SubscriptionPlan
            func update(id: String, _ request: [PayPal.Patch]) async throws(PayPal.Failure)
            func activate(id: String) async throws(PayPal.Failure)
            func deactivate(id: String) async throws(PayPal.Failure)
            func updatePricingSchemes(id: String, _ request: PayPalContracts.API.V1.Billing.Plans.Request.UpdatePricingSchemes) async throws(PayPal.Failure)
        }
    }
}

extension PayPalContracts.API.V1.Billing.Plans: HTTP.Interface {}

extension PayPalContracts.API.V1.Billing.Plans.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/billing/plans"
        HTTP.Query.form(PayPalContracts.API.V1.Billing.Plans.Request.ListQuery.self)
        HTTP.Header.record(PayPalContracts.API.V1.Billing.Plans.Request.ListHeaders.self)
    }
}

extension PayPalContracts.API.V1.Billing.Plans.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/billing/plans"
        HTTP.Header.record(PayPalContracts.API.V1.Billing.Plans.Request.CreateHeaders.self)
        HTTP.Body.json(PayPalContracts.API.V1.Billing.Plans.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<PayPal.SubscriptionPlan.Codec>>, PayPal.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(PayPal.SubscriptionPlan.coder)), or: PayPal.Failure.refusal)
    }
}

extension PayPalContracts.API.V1.Billing.Plans.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/billing/plans"
        \.id
    }
}

extension PayPalContracts.API.V1.Billing.Plans.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/billing/plans"
        \.id
        HTTP.Body.json([PayPal.Patch].self)
    }
}

extension PayPalContracts.API.V1.Billing.Plans.Activate: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/billing/plans"
        \.id
        "activate"
    }
}

extension PayPalContracts.API.V1.Billing.Plans.Deactivate: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/billing/plans"
        \.id
        "deactivate"
    }
}

extension PayPalContracts.API.V1.Billing.Plans.UpdatePricingSchemes: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/billing/plans"
        \.id
        "update-pricing-schemes"
        HTTP.Body.json(PayPalContracts.API.V1.Billing.Plans.Request.UpdatePricingSchemes.self)
    }
}

extension PayPalContracts.API.V1.Billing.Plans {
    public enum Request {}
}

extension PayPalContracts.API.V1.Billing.Plans.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var productId: String?
        public var pageSize: Int64?
        public var page: Int64?
        public var totalRequired: Bool?

        public init(productId: String? = nil, pageSize: Int64? = nil, page: Int64? = nil, totalRequired: Bool? = nil) {
            self.productId = productId
            self.pageSize = pageSize
            self.page = page
            self.totalRequired = totalRequired
        }
    }
}

extension PayPalContracts.API.V1.Billing.Plans.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var prefer: String?

        public init(prefer: String? = nil) {
            self.prefer = prefer
        }
    }
}

extension PayPalContracts.API.V1.Billing.Plans.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var prefer: String?
        public var payPalRequestId: String?

        public init(prefer: String? = nil, payPalRequestId: String? = nil) {
            self.prefer = prefer
            self.payPalRequestId = payPalRequestId
        }
    }
}

extension PayPalContracts.API.V1.Billing.Plans.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var productId: String
        public var name: String
        public var billingCycles: [PayPal.SubscriptionBillingCycle]
        public var paymentPreferences: PayPal.PaymentPreferences
        public var status: PayPalContracts.API.V1.Billing.Plans.Request.Create.Status?
        public var description: String?
        public var taxes: PayPal.Taxes?
        public var quantitySupported: Bool?

        public init(
            productId: String,
            name: String,
            billingCycles: [PayPal.SubscriptionBillingCycle],
            paymentPreferences: PayPal.PaymentPreferences,
            status: PayPalContracts.API.V1.Billing.Plans.Request.Create.Status? = nil,
            description: String? = nil,
            taxes: PayPal.Taxes? = nil,
            quantitySupported: Bool? = nil
        ) {
            self.productId = productId
            self.name = name
            self.billingCycles = billingCycles
            self.paymentPreferences = paymentPreferences
            self.status = status
            self.description = description
            self.taxes = taxes
            self.quantitySupported = quantitySupported
        }
    }
}

extension PayPalContracts.API.V1.Billing.Plans.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdatePricingSchemes: Hashable, Sendable, JSON.Coded {
        public var pricingSchemes: [PayPal.UpdatePricingSchemeRequest]

        public init(pricingSchemes: [PayPal.UpdatePricingSchemeRequest]) {
            self.pricingSchemes = pricingSchemes
        }
    }
}

extension PayPalContracts.API.V1.Billing.Plans.Request.ListHeaders {
    public static var names: [String] { ["Prefer"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(prefer: values.prefer)
    }

    public var values: Values { .init(prefer: prefer) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension PayPalContracts.API.V1.Billing.Plans.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Prefer")
        public var prefer: String?

        public init(prefer: String? = nil) {
            self.prefer = prefer
        }
    }
}

extension PayPalContracts.API.V1.Billing.Plans.Request.CreateHeaders {
    public static var names: [String] { ["Prefer", "PayPal-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(prefer: values.prefer, payPalRequestId: values.payPalRequestId)
    }

    public var values: Values { .init(prefer: prefer, payPalRequestId: payPalRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension PayPalContracts.API.V1.Billing.Plans.Request.CreateHeaders {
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

extension PayPalContracts.API.V1.Billing.Plans.Request.Create.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CREATED": .created
            case "INACTIVE": .inactive
            case "ACTIVE": .active
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .created: "CREATED"
        case .inactive: "INACTIVE"
        case .active: "ACTIVE"
        case .other(let value): value
        }
    }
}

extension PayPalContracts.API.V1.Billing.Plans.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case inactive
        case active
        case other(String)
    }
}
