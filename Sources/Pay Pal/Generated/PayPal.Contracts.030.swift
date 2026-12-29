public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Pay_Pal_Types

extension PayPalContracts.API.V1.Billing.Subscriptions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transactions: Transactions.Interface, Sendable {
        public protocol Interface {
            func list(id: String, _ query: PayPalContracts.API.V1.Billing.Subscriptions.Transactions.Request.ListQuery) async throws(PayPal.Failure) -> PayPal.TransactionsList
        }
    }
}

extension PayPalContracts.API.V1.Billing.Subscriptions.Transactions: HTTP.Interface {}

extension PayPalContracts.API.V1.Billing.Subscriptions.Transactions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/billing/subscriptions"
        \.id
        "transactions"
        HTTP.Query.form(PayPalContracts.API.V1.Billing.Subscriptions.Transactions.Request.ListQuery.self)
    }
}

extension PayPalContracts.API.V1.Billing.Subscriptions.Transactions {
    public enum Request {}
}

extension PayPalContracts.API.V1.Billing.Subscriptions.Transactions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var startTime: String
        public var endTime: String

        public init(startTime: String, endTime: String) {
            self.startTime = startTime
            self.endTime = endTime
        }
    }
}
