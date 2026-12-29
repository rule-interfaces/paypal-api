public import HTTP
public import HTTP_Router_Interface
public import Interface

extension PayPalContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Invoicing: Invoicing.Interface, Sendable {
        public protocol Interface {
            var invoices: PayPalContracts.API.V2.Invoicing.Invoices { get }
            var generateNextInvoiceNumber: PayPalContracts.API.V2.Invoicing.GenerateNextInvoiceNumber { get }
            var searchInvoices: PayPalContracts.API.V2.Invoicing.SearchInvoices { get }
            var templates: PayPalContracts.API.V2.Invoicing.Templates { get }
            var accountingSync: PayPalContracts.API.V2.Invoicing.AccountingSync { get }
        }
    }
}

extension PayPalContracts.API.V2.Invoicing: HTTP.Interface {}
