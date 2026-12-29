public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Pay_Pal_Types

extension PayPalContracts.API.V2.Invoicing.AccountingSync.Invoices {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Connections: Connections.Interface, Sendable {
        public protocol Interface {
            func list(id: String) async throws(PayPal.Failure) -> PayPal.InvoiceConnectionDetails
        }
    }
}

extension PayPalContracts.API.V2.Invoicing.AccountingSync.Invoices.Connections: HTTP.Interface {}

extension PayPalContracts.API.V2.Invoicing.AccountingSync.Invoices.Connections.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/invoicing/accounting-sync/invoices"
        \.id
        "connections"
    }
}
