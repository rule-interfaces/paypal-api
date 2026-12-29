import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPalContracts.API.V1.Payments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Payouts: Payouts.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: PayPalContracts.API.V1.Payments.Payouts.Request.CreateHeaders,
                _ request: PayPalContracts.API.V1.Payments.Payouts.Request.Create
            ) async throws(PayPal.Failure) -> PayPal.Payout
            func get(id: String, _ query: PayPalContracts.API.V1.Payments.Payouts.Request.GetQuery) async throws(PayPal.Failure) -> PayPal.PayoutBatch
        }
    }
}

extension PayPalContracts.API.V1.Payments.Payouts: HTTP.Interface {}

extension PayPalContracts.API.V1.Payments.Payouts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/payments/payouts"
        HTTP.Header.record(PayPalContracts.API.V1.Payments.Payouts.Request.CreateHeaders.self)
        HTTP.Body.json(PayPalContracts.API.V1.Payments.Payouts.Request.Create.self)
    }
}

extension PayPalContracts.API.V1.Payments.Payouts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/payments/payouts"
        \.id
        HTTP.Query.form(PayPalContracts.API.V1.Payments.Payouts.Request.GetQuery.self)
    }
}

extension PayPalContracts.API.V1.Payments.Payouts {
    public enum Request {}
}

extension PayPalContracts.API.V1.Payments.Payouts.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var payPalRequestId: String?

        public init(payPalRequestId: String? = nil) {
            self.payPalRequestId = payPalRequestId
        }
    }
}

extension PayPalContracts.API.V1.Payments.Payouts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var senderBatchHeader: PayPal.SenderBatchHeader
        public var items: [PayPal.PayoutItemRequest]

        public init(senderBatchHeader: PayPal.SenderBatchHeader, items: [PayPal.PayoutItemRequest]) {
            self.senderBatchHeader = senderBatchHeader
            self.items = items
        }
    }
}

extension PayPalContracts.API.V1.Payments.Payouts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var page: Int64?
        public var pageSize: Int64?
        public var totalRequired: Bool?

        public init(fields: String? = nil, page: Int64? = nil, pageSize: Int64? = nil, totalRequired: Bool? = nil) {
            self.fields = fields
            self.page = page
            self.pageSize = pageSize
            self.totalRequired = totalRequired
        }
    }
}

extension PayPalContracts.API.V1.Payments.Payouts.Request.CreateHeaders {
    public static var names: [String] { ["PayPal-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(payPalRequestId: values.payPalRequestId)
    }

    public var values: Values { .init(payPalRequestId: payPalRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension PayPalContracts.API.V1.Payments.Payouts.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("PayPal-Request-Id")
        public var payPalRequestId: String?

        public init(payPalRequestId: String? = nil) {
            self.payPalRequestId = payPalRequestId
        }
    }
}
