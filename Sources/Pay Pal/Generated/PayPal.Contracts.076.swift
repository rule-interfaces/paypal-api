public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPal.Path.V2.Invoicing {
    public struct GenerateNextInvoiceNumber: Sendable {
        package let contract: PayPalContracts.API
    }
}

extension PayPal.Path.V2.Invoicing {
    public var generateNextInvoiceNumber: PayPal.Path.V2.Invoicing.GenerateNextInvoiceNumber { .init(contract: contract) }
}

extension PayPal.Path.V2.Invoicing.GenerateNextInvoiceNumber {
    public func generate(fetchId: Bool? = nil) async throws(PayPal.Failure) -> PayPal.InvoiceNumber {
        try await self.contract.v2.invoicing.generateNextInvoiceNumber.generate(PayPalContracts.API.V2.Invoicing.GenerateNextInvoiceNumber.Request.Generate(fetchId: fetchId))
    }
}
