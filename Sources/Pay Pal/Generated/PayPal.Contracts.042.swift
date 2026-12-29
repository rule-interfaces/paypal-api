public import HTTP
public import HTTP_Router_Interface
public import Interface

extension PayPalContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reporting: Reporting.Interface, Sendable {
        public protocol Interface {
            var transactions: PayPalContracts.API.V1.Reporting.Transactions { get }
            var balances: PayPalContracts.API.V1.Reporting.Balances { get }
        }
    }
}

extension PayPalContracts.API.V1.Reporting: HTTP.Interface {}
