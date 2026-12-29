public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPal.Path.V2.Invoicing.AccountingSync.Merchant {
    public struct Connections: Sendable {
        package let contract: PayPalContracts.API
    }
}

extension PayPal.Path.V2.Invoicing.AccountingSync.Merchant {
    public var connections: PayPal.Path.V2.Invoicing.AccountingSync.Merchant.Connections { .init(contract: contract) }
}

extension PayPal.Path.V2.Invoicing.AccountingSync.Merchant.Connections {
    public func list() async throws(PayPal.Failure) -> PayPal.Connections { try await self.contract.v2.invoicing.accountingSync.merchant.connections.list() }
}
