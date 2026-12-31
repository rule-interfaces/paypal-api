public import HTTP
public import HTTP_Router_Reply
public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPal.Path.V2.Checkout {
    public struct Order: Sendable {
        package let contract: PayPalContracts.API
        package let id: String
    }
}

extension PayPal.Path.V2.Checkout {
    public func order(_ id: String) -> PayPal.Path.V2.Checkout.Order { .init(contract: contract, id: id) }
}

extension PayPal.Path.V2.Checkout.Order {
    public func get(fields: String? = nil, payPalAuthAssertion: String? = nil) async throws(PayPal.Failure) -> PayPal.Order {
        try await self.contract.v2.checkout.orders.get(
            id: self.id,
            PayPalContracts.API.V2.Checkout.Orders.Request.GetQuery(fields: fields),
            PayPalContracts.API.V2.Checkout.Orders.Request.GetHeaders(payPalAuthAssertion: payPalAuthAssertion)
        )
    }

    public func update(_ headers: PayPalContracts.API.V2.Checkout.Orders.Request.UpdateHeaders, _ request: [PayPal.Patch]) async throws(PayPal.Failure) {
        try await self.contract.v2.checkout.orders.update(id: self.id, headers, request)
    }

    public func confirmPaymentSource(
        paymentSource: PayPal.Indirect<PayPal.PaymentSource>,
        applicationContext: PayPal.OrderConfirmApplicationContext? = nil,
        payPalClientMetadataId: String? = nil,
        payPalAuthAssertion: String? = nil,
        prefer: String? = nil
    ) async throws(PayPal.Failure) -> PayPal.Order {
        try await self.contract.v2.checkout.orders.confirmPaymentSource(
            id: self.id,
            PayPalContracts.API.V2.Checkout.Orders.Request.ConfirmPaymentSourceHeaders(payPalClientMetadataId: payPalClientMetadataId, payPalAuthAssertion: payPalAuthAssertion, prefer: prefer),
            PayPalContracts.API.V2.Checkout.Orders.Request.ConfirmPaymentSource(paymentSource: paymentSource, applicationContext: applicationContext)
        )
    }

    public func authorize(
        paymentSource: PayPal.Indirect<PayPal.PaymentSource>? = nil,
        payPalRequestId: String? = nil,
        prefer: String? = nil,
        payPalClientMetadataId: String? = nil,
        payPalAuthAssertion: String? = nil
    ) async throws(PayPal.Failure) -> PayPal.OrderAuthorizeResponse {
        try await self.contract.v2.checkout.orders.authorize(
            id: self.id,
            PayPalContracts.API.V2.Checkout.Orders.Request.AuthorizeHeaders(
                payPalRequestId: payPalRequestId,
                prefer: prefer,
                payPalClientMetadataId: payPalClientMetadataId,
                payPalAuthAssertion: payPalAuthAssertion
            ),
            PayPalContracts.API.V2.Checkout.Orders.Request.Authorize(paymentSource: paymentSource)
        ).body
    }

    public func capture(
        paymentSource: PayPal.Indirect<PayPalContracts.API.V2.Checkout.Orders.Request.Capture.PaymentSource>? = nil,
        payPalRequestId: String? = nil,
        prefer: String? = nil,
        payPalClientMetadataId: String? = nil,
        payPalAuthAssertion: String? = nil
    ) async throws(PayPal.Failure) -> PayPal.Order {
        try await self.contract.v2.checkout.orders.capture(
            id: self.id,
            PayPalContracts.API.V2.Checkout.Orders.Request.CaptureHeaders(
                payPalRequestId: payPalRequestId,
                prefer: prefer,
                payPalClientMetadataId: payPalClientMetadataId,
                payPalAuthAssertion: payPalAuthAssertion
            ),
            PayPalContracts.API.V2.Checkout.Orders.Request.Capture(paymentSource: paymentSource)
        ).body
    }

    public func track(
        trackingNumber: String,
        carrier: String,
        captureId: String,
        carrierNameOther: String? = nil,
        notifyPayer: Bool? = nil,
        items: [PayPal.TrackerItem]? = nil,
        payPalAuthAssertion: String? = nil
    ) async throws(PayPal.Failure) -> PayPal.Order {
        try await self.contract.v2.checkout.orders.track(
            id: self.id,
            PayPalContracts.API.V2.Checkout.Orders.Request.TrackHeaders(payPalAuthAssertion: payPalAuthAssertion),
            PayPalContracts.API.V2.Checkout.Orders.Request.Track(
                trackingNumber: trackingNumber,
                carrier: carrier,
                captureId: captureId,
                carrierNameOther: carrierNameOther,
                notifyPayer: notifyPayer,
                items: items
            )
        ).body
    }

    public func authorizeReply(
        paymentSource: PayPal.Indirect<PayPal.PaymentSource>? = nil,
        payPalRequestId: String? = nil,
        prefer: String? = nil,
        payPalClientMetadataId: String? = nil,
        payPalAuthAssertion: String? = nil
    ) async throws(PayPal.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, PayPal.OrderAuthorizeResponse> {
        try await self.contract.v2.checkout.orders.authorize(
            id: self.id,
            PayPalContracts.API.V2.Checkout.Orders.Request.AuthorizeHeaders(
                payPalRequestId: payPalRequestId,
                prefer: prefer,
                payPalClientMetadataId: payPalClientMetadataId,
                payPalAuthAssertion: payPalAuthAssertion
            ),
            PayPalContracts.API.V2.Checkout.Orders.Request.Authorize(paymentSource: paymentSource)
        )
    }

    public func captureReply(
        paymentSource: PayPal.Indirect<PayPalContracts.API.V2.Checkout.Orders.Request.Capture.PaymentSource>? = nil,
        payPalRequestId: String? = nil,
        prefer: String? = nil,
        payPalClientMetadataId: String? = nil,
        payPalAuthAssertion: String? = nil
    ) async throws(PayPal.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, PayPal.Order> {
        try await self.contract.v2.checkout.orders.capture(
            id: self.id,
            PayPalContracts.API.V2.Checkout.Orders.Request.CaptureHeaders(
                payPalRequestId: payPalRequestId,
                prefer: prefer,
                payPalClientMetadataId: payPalClientMetadataId,
                payPalAuthAssertion: payPalAuthAssertion
            ),
            PayPalContracts.API.V2.Checkout.Orders.Request.Capture(paymentSource: paymentSource)
        )
    }

    public func trackReply(
        trackingNumber: String,
        carrier: String,
        captureId: String,
        carrierNameOther: String? = nil,
        notifyPayer: Bool? = nil,
        items: [PayPal.TrackerItem]? = nil,
        payPalAuthAssertion: String? = nil
    ) async throws(PayPal.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, PayPal.Order> {
        try await self.contract.v2.checkout.orders.track(
            id: self.id,
            PayPalContracts.API.V2.Checkout.Orders.Request.TrackHeaders(payPalAuthAssertion: payPalAuthAssertion),
            PayPalContracts.API.V2.Checkout.Orders.Request.Track(
                trackingNumber: trackingNumber,
                carrier: carrier,
                captureId: captureId,
                carrierNameOther: carrierNameOther,
                notifyPayer: notifyPayer,
                items: items
            )
        )
    }
}
