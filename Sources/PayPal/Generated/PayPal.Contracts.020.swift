public import HTTP
public import HTTP_Router_Interface
public import Interface

extension PayPalContracts.API.V2.Invoicing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AccountingSync: AccountingSync.Interface, Sendable {
        public protocol Interface {
            var merchant: PayPalContracts.API.V2.Invoicing.AccountingSync.Merchant { get }
            var invoices: PayPalContracts.API.V2.Invoicing.AccountingSync.Invoices { get }
        }
    }
}

extension PayPalContracts.API.V2.Invoicing.AccountingSync: HTTP.Interface {}
