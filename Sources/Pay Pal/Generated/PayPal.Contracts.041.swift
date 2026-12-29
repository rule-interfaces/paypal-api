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

extension PayPalContracts.API.V1.Reporting {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Balances: Balances.Interface, Sendable {
        public protocol Interface {
            func get(_ query: PayPalContracts.API.V1.Reporting.Balances.Request.GetQuery) async throws(PayPal.Failure) -> PayPal.BalancesResponse
        }
    }
}

extension PayPalContracts.API.V1.Reporting.Balances: HTTP.Interface {}

extension PayPalContracts.API.V1.Reporting.Balances.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/reporting/balances"
        HTTP.Query.form(PayPalContracts.API.V1.Reporting.Balances.Request.GetQuery.self)
    }
}

extension PayPalContracts.API.V1.Reporting.Balances {
    public enum Request {}
}

extension PayPalContracts.API.V1.Reporting.Balances.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var asOfTime: String?
        public var currencyCode: String?

        public init(asOfTime: String? = nil, currencyCode: String? = nil) {
            self.asOfTime = asOfTime
            self.currencyCode = currencyCode
        }
    }
}
