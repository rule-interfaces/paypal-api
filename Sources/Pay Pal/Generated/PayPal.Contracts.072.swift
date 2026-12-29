public import HTTP
public import HTTP_Router_Reply
public import Pay_Pal_Types

extension PayPal.Path.V2.Payments {
    public struct Capture: Sendable {
        package let contract: PayPalContracts.API
        package let captureId: String
    }
}

extension PayPal.Path.V2.Payments {
    public func capture(_ captureId: String) -> PayPal.Path.V2.Payments.Capture { .init(contract: contract, captureId: captureId) }
}

extension PayPal.Path.V2.Payments.Capture {
    public func get() async throws(PayPal.Failure) -> PayPal.CaptureDetails { try await self.contract.v2.payments.captures.get(captureId: self.captureId) }

    public func refund(
        _ headers: PayPalContracts.API.V2.Payments.Captures.Request.RefundHeaders,
        _ request: PayPalContracts.API.V2.Payments.Captures.Request.Refund
    ) async throws(PayPal.Failure) -> PayPal.PaymentsRefund {
        try await self.contract.v2.payments.captures.refund(captureId: self.captureId, headers, request).body
    }

    public func refundReply(
        _ headers: PayPalContracts.API.V2.Payments.Captures.Request.RefundHeaders,
        _ request: PayPalContracts.API.V2.Payments.Captures.Request.Refund
    ) async throws(PayPal.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, PayPal.PaymentsRefund> {
        try await self.contract.v2.payments.captures.refund(captureId: self.captureId, headers, request)
    }
}
