public import HTTP
public import HTTP_Router_Interface
public import Interface

extension PayPalContracts.API.V2.Invoicing.AccountingSync {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Merchant: Merchant.Interface, Sendable {
        public protocol Interface {
            var connections: PayPalContracts.API.V2.Invoicing.AccountingSync.Merchant.Connections { get }
        }
    }
}

extension PayPalContracts.API.V2.Invoicing.AccountingSync.Merchant: HTTP.Interface {}
