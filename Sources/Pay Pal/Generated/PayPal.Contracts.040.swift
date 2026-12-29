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
    public struct Transactions: Transactions.Interface, Sendable {
        public protocol Interface {
            func list(_ query: PayPalContracts.API.V1.Reporting.Transactions.Request.ListQuery) async throws(PayPal.Failure) -> PayPal.SearchResponse
        }
    }
}

extension PayPalContracts.API.V1.Reporting.Transactions: HTTP.Interface {}

extension PayPalContracts.API.V1.Reporting.Transactions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/reporting/transactions"
        HTTP.Query.form(PayPalContracts.API.V1.Reporting.Transactions.Request.ListQuery.self)
    }
}

extension PayPalContracts.API.V1.Reporting.Transactions {
    public enum Request {}
}

extension PayPalContracts.API.V1.Reporting.Transactions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var startDate: String
        public var endDate: String
        public var transactionId: String?
        public var transactionType: String?
        public var transactionStatus: String?
        public var transactionAmount: String?
        public var transactionCurrency: String?
        public var paymentInstrumentType: String?
        public var storeId: String?
        public var terminalId: String?
        public var fields: String?
        public var balanceAffectingRecordsOnly: String?
        public var pageSize: Int64?
        public var page: Int64?

        public init(
            startDate: String,
            endDate: String,
            transactionId: String? = nil,
            transactionType: String? = nil,
            transactionStatus: String? = nil,
            transactionAmount: String? = nil,
            transactionCurrency: String? = nil,
            paymentInstrumentType: String? = nil,
            storeId: String? = nil,
            terminalId: String? = nil,
            fields: String? = nil,
            balanceAffectingRecordsOnly: String? = nil,
            pageSize: Int64? = nil,
            page: Int64? = nil
        ) {
            self.startDate = startDate
            self.endDate = endDate
            self.transactionId = transactionId
            self.transactionType = transactionType
            self.transactionStatus = transactionStatus
            self.transactionAmount = transactionAmount
            self.transactionCurrency = transactionCurrency
            self.paymentInstrumentType = paymentInstrumentType
            self.storeId = storeId
            self.terminalId = terminalId
            self.fields = fields
            self.balanceAffectingRecordsOnly = balanceAffectingRecordsOnly
            self.pageSize = pageSize
            self.page = page
        }
    }
}
