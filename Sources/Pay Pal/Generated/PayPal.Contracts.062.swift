public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPal.Path.V2.Checkout.Orders {
    public struct OrderUpdateCallback: Sendable {
        package let contract: PayPalContracts.API
    }
}

extension PayPal.Path.V2.Checkout.Orders {
    public var orderUpdateCallback: PayPal.Path.V2.Checkout.Orders.OrderUpdateCallback { .init(contract: contract) }
}

extension PayPal.Path.V2.Checkout.Orders.OrderUpdateCallback {
    public func create(
        purchaseUnits: [PayPal.PurchaseUnitRequest],
        id: String? = nil,
        shippingAddress: PayPalContracts.API.V2.Checkout.Orders.OrderUpdateCallback.Request.Create.ShippingAddress? = nil,
        shippingOption: PayPalContracts.API.V2.Checkout.Orders.OrderUpdateCallback.Request.Create.ShippingOption? = nil
    ) async throws(PayPal.Failure) -> PayPal.OrderUpdateCallbackResponse {
        try await self.contract.v2.checkout.orders.orderUpdateCallback.create(
            PayPalContracts.API.V2.Checkout.Orders.OrderUpdateCallback.Request.Create(purchaseUnits: purchaseUnits, id: id, shippingAddress: shippingAddress, shippingOption: shippingOption)
        )
    }
}
