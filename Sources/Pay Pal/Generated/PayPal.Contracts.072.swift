public import HTTP
public import HTTP_Router_Reply
public import Pay_Pal_Types
public import Pay_Pal_Types_1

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
        amount: PayPal.Money? = nil,
        customId: String? = nil,
        invoiceId: String? = nil,
        noteToPayer: String? = nil,
        paymentInstruction: PayPal.RefundPaymentInstruction? = nil,
        payPalRequestId: String? = nil,
        prefer: String? = nil,
        payPalAuthAssertion: String? = nil
    ) async throws(PayPal.Failure) -> PayPal.PaymentsRefund {
        try await self.contract.v2.payments.captures.refund(
            captureId: self.captureId,
            PayPalContracts.API.V2.Payments.Captures.Request.RefundHeaders(payPalRequestId: payPalRequestId, prefer: prefer, payPalAuthAssertion: payPalAuthAssertion),
            PayPalContracts.API.V2.Payments.Captures.Request.Refund(amount: amount, customId: customId, invoiceId: invoiceId, noteToPayer: noteToPayer, paymentInstruction: paymentInstruction)
        ).body
    }

    public func refundReply(
        amount: PayPal.Money? = nil,
        customId: String? = nil,
        invoiceId: String? = nil,
        noteToPayer: String? = nil,
        paymentInstruction: PayPal.RefundPaymentInstruction? = nil,
        payPalRequestId: String? = nil,
        prefer: String? = nil,
        payPalAuthAssertion: String? = nil
    ) async throws(PayPal.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, PayPal.PaymentsRefund> {
        try await self.contract.v2.payments.captures.refund(
            captureId: self.captureId,
            PayPalContracts.API.V2.Payments.Captures.Request.RefundHeaders(payPalRequestId: payPalRequestId, prefer: prefer, payPalAuthAssertion: payPalAuthAssertion),
            PayPalContracts.API.V2.Payments.Captures.Request.Refund(amount: amount, customId: customId, invoiceId: invoiceId, noteToPayer: noteToPayer, paymentInstruction: paymentInstruction)
        )
    }
}
