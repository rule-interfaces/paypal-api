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

extension PayPalContracts.API.V3.Vault {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PaymentTokens: PaymentTokens.Interface, Sendable {
        public protocol Interface {
            func list(_ query: PayPalContracts.API.V3.Vault.PaymentTokens.Request.ListQuery) async throws(PayPal.Failure) -> PayPal.CustomerVaultPaymentTokensResponse
            func create(
                _ headers: PayPalContracts.API.V3.Vault.PaymentTokens.Request.CreateHeaders,
                _ request: PayPalContracts.API.V3.Vault.PaymentTokens.Request.Create
            ) async throws(PayPal.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, PayPal.PaymentTokenResponse>
            func get(id: String) async throws(PayPal.Failure) -> PayPal.PaymentTokenResponse
            func delete(id: String) async throws(PayPal.Failure)
        }
    }
}

extension PayPalContracts.API.V3.Vault.PaymentTokens: HTTP.Interface {}

extension PayPalContracts.API.V3.Vault.PaymentTokens.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/vault/payment-tokens"
        HTTP.Query.form(PayPalContracts.API.V3.Vault.PaymentTokens.Request.ListQuery.self)
    }
}

extension PayPalContracts.API.V3.Vault.PaymentTokens.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/vault/payment-tokens"
        HTTP.Header.record(PayPalContracts.API.V3.Vault.PaymentTokens.Request.CreateHeaders.self)
        HTTP.Body.json(PayPalContracts.API.V3.Vault.PaymentTokens.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<PayPal.PaymentTokenResponse.Codec>>, PayPal.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(PayPal.PaymentTokenResponse.coder)), or: PayPal.Failure.refusal)
    }
}

extension PayPalContracts.API.V3.Vault.PaymentTokens.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/vault/payment-tokens"
        \.id
    }
}

extension PayPalContracts.API.V3.Vault.PaymentTokens.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/vault/payment-tokens"
        \.id
    }
}

extension PayPalContracts.API.V3.Vault.PaymentTokens {
    public enum Request {}
}

extension PayPalContracts.API.V3.Vault.PaymentTokens.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var customerId: String
        public var pageSize: Int64?
        public var page: Int64?
        public var totalRequired: Bool?

        public init(customerId: String, pageSize: Int64? = nil, page: Int64? = nil, totalRequired: Bool? = nil) {
            self.customerId = customerId
            self.pageSize = pageSize
            self.page = page
            self.totalRequired = totalRequired
        }
    }
}

extension PayPalContracts.API.V3.Vault.PaymentTokens.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var payPalRequestId: String?

        public init(payPalRequestId: String? = nil) {
            self.payPalRequestId = payPalRequestId
        }
    }
}

extension PayPalContracts.API.V3.Vault.PaymentTokens.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var paymentSource: PayPal.PaymentSourceRequest
        public var customer: PayPalContracts.API.V3.Vault.PaymentTokens.Request.Create.Customer?

        public init(paymentSource: PayPal.PaymentSourceRequest, customer: PayPalContracts.API.V3.Vault.PaymentTokens.Request.Create.Customer? = nil) {
            self.paymentSource = paymentSource
            self.customer = customer
        }
    }
}

extension PayPalContracts.API.V3.Vault.PaymentTokens.Request.CreateHeaders {
    public static var names: [String] { ["PayPal-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(payPalRequestId: values.payPalRequestId)
    }

    public var values: Values { .init(payPalRequestId: payPalRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension PayPalContracts.API.V3.Vault.PaymentTokens.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("PayPal-Request-Id")
        public var payPalRequestId: String?

        public init(payPalRequestId: String? = nil) {
            self.payPalRequestId = payPalRequestId
        }
    }
}

extension PayPalContracts.API.V3.Vault.PaymentTokens.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Customer: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var merchantCustomerId: String?

        public init(id: String? = nil, merchantCustomerId: String? = nil) {
            self.id = id
            self.merchantCustomerId = merchantCustomerId
        }
    }
}
