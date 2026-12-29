public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPalContracts.API.V2.Invoicing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GenerateNextInvoiceNumber: GenerateNextInvoiceNumber.Interface, Sendable {
        public protocol Interface {
            func generate(_ request: PayPalContracts.API.V2.Invoicing.GenerateNextInvoiceNumber.Request.Generate) async throws(PayPal.Failure) -> PayPal.InvoiceNumber
        }
    }
}

extension PayPalContracts.API.V2.Invoicing.GenerateNextInvoiceNumber: HTTP.Interface {}

extension PayPalContracts.API.V2.Invoicing.GenerateNextInvoiceNumber.Generate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/invoicing/generate-next-invoice-number"
        HTTP.Body.json(PayPalContracts.API.V2.Invoicing.GenerateNextInvoiceNumber.Request.Generate.self)
    }
}

extension PayPalContracts.API.V2.Invoicing.GenerateNextInvoiceNumber {
    public enum Request {}
}

extension PayPalContracts.API.V2.Invoicing.GenerateNextInvoiceNumber.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Generate: Hashable, Sendable, JSON.Coded {
        public var fetchId: Bool?

        public init(fetchId: Bool? = nil) {
            self.fetchId = fetchId
        }
    }
}
