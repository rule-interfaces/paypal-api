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

extension PayPalContracts.API.V1.PaymentExperience {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct WebProfiles: WebProfiles.Interface, Sendable {
        public protocol Interface {
            func list() async throws(PayPal.Failure) -> [PayPal.WebProfile]
            func create(
                _ headers: PayPalContracts.API.V1.PaymentExperience.WebProfiles.Request.CreateHeaders,
                _ request: PayPalContracts.API.V1.PaymentExperience.WebProfiles.Request.Create
            ) async throws(PayPal.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, PayPal.WebProfile>
            func get(id: String) async throws(PayPal.Failure) -> PayPal.WebProfile
            func replace(id: String, _ request: PayPalContracts.API.V1.PaymentExperience.WebProfiles.Request.Replace) async throws(PayPal.Failure)
            func update(id: String, _ request: [PayPal.Patch]) async throws(PayPal.Failure)
            func delete(id: String) async throws(PayPal.Failure)
        }
    }
}

extension PayPalContracts.API.V1.PaymentExperience.WebProfiles: HTTP.Interface {}

extension PayPalContracts.API.V1.PaymentExperience.WebProfiles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/payment-experience/web-profiles"
    }
}

extension PayPalContracts.API.V1.PaymentExperience.WebProfiles.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/payment-experience/web-profiles"
        HTTP.Header.record(PayPalContracts.API.V1.PaymentExperience.WebProfiles.Request.CreateHeaders.self)
        HTTP.Body.json(PayPalContracts.API.V1.PaymentExperience.WebProfiles.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<PayPal.WebProfile.Codec>>, PayPal.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(PayPal.WebProfile.coder)), or: PayPal.Failure.refusal)
    }
}

extension PayPalContracts.API.V1.PaymentExperience.WebProfiles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/payment-experience/web-profiles"
        \.id
    }
}

extension PayPalContracts.API.V1.PaymentExperience.WebProfiles.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/payment-experience/web-profiles"
        \.id
        HTTP.Body.json(PayPalContracts.API.V1.PaymentExperience.WebProfiles.Request.Replace.self)
    }
}

extension PayPalContracts.API.V1.PaymentExperience.WebProfiles.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/payment-experience/web-profiles"
        \.id
        HTTP.Body.json([PayPal.Patch].self)
    }
}

extension PayPalContracts.API.V1.PaymentExperience.WebProfiles.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/payment-experience/web-profiles"
        \.id
    }
}

extension PayPalContracts.API.V1.PaymentExperience.WebProfiles {
    public enum Request {}
}

extension PayPalContracts.API.V1.PaymentExperience.WebProfiles.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var payPalRequestId: String

        public init(payPalRequestId: String) {
            self.payPalRequestId = payPalRequestId
        }
    }
}

extension PayPalContracts.API.V1.PaymentExperience.WebProfiles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var id: String?
        public var temporary: Bool?
        public var flowConfig: PayPal.FlowConfig?
        public var inputFields: PayPal.InputFields?
        public var presentation: PayPal.Presentation?

        public init(name: String, id: String? = nil, temporary: Bool? = nil, flowConfig: PayPal.FlowConfig? = nil, inputFields: PayPal.InputFields? = nil, presentation: PayPal.Presentation? = nil) {
            self.name = name
            self.id = id
            self.temporary = temporary
            self.flowConfig = flowConfig
            self.inputFields = inputFields
            self.presentation = presentation
        }
    }
}

extension PayPalContracts.API.V1.PaymentExperience.WebProfiles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var id: String?
        public var temporary: Bool?
        public var flowConfig: PayPal.FlowConfig?
        public var inputFields: PayPal.InputFields?
        public var presentation: PayPal.Presentation?

        public init(name: String, id: String? = nil, temporary: Bool? = nil, flowConfig: PayPal.FlowConfig? = nil, inputFields: PayPal.InputFields? = nil, presentation: PayPal.Presentation? = nil) {
            self.name = name
            self.id = id
            self.temporary = temporary
            self.flowConfig = flowConfig
            self.inputFields = inputFields
            self.presentation = presentation
        }
    }
}

extension PayPalContracts.API.V1.PaymentExperience.WebProfiles.Request.CreateHeaders {
    public static var names: [String] { ["PayPal-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(payPalRequestId: values.payPalRequestId)
    }

    public var values: Values { .init(payPalRequestId: payPalRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension PayPalContracts.API.V1.PaymentExperience.WebProfiles.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("PayPal-Request-Id")
        public var payPalRequestId: String

        public init(payPalRequestId: String) {
            self.payPalRequestId = payPalRequestId
        }
    }
}
