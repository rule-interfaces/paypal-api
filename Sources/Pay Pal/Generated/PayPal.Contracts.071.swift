public import HTTP
public import HTTP_Router_Reply
public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPal.Path.V2.Payments {
    public struct Authorization: Sendable {
        package let contract: PayPalContracts.API
        package let authorizationId: String
    }
}

extension PayPal.Path.V2.Payments {
    public func authorization(_ authorizationId: String) -> PayPal.Path.V2.Payments.Authorization { .init(contract: contract, authorizationId: authorizationId) }
}

extension PayPal.Path.V2.Payments.Authorization {
    public func get(payPalAuthAssertion: String? = nil) async throws(PayPal.Failure) -> PayPal.AuthorizationDetails {
        try await self.contract.v2.payments.authorizations.get(
            authorizationId: self.authorizationId,
            PayPalContracts.API.V2.Payments.Authorizations.Request.GetHeaders(payPalAuthAssertion: payPalAuthAssertion)
        )
    }

    public func capture(
        invoiceId: String? = nil,
        noteToPayer: String? = nil,
        amount: PayPal.Money? = nil,
        finalCapture: Bool? = nil,
        paymentInstruction: PayPalContracts.API.V2.Payments.Authorizations.Request.Capture.PaymentInstruction? = nil,
        softDescriptor: String? = nil,
        payPalRequestId: String? = nil,
        prefer: String? = nil,
        payPalAuthAssertion: String? = nil
    ) async throws(PayPal.Failure) -> PayPal.CaptureDetails {
        try await self.contract.v2.payments.authorizations.capture(
            authorizationId: self.authorizationId,
            PayPalContracts.API.V2.Payments.Authorizations.Request.CaptureHeaders(payPalRequestId: payPalRequestId, prefer: prefer, payPalAuthAssertion: payPalAuthAssertion),
            PayPalContracts.API.V2.Payments.Authorizations.Request.Capture(
                invoiceId: invoiceId,
                noteToPayer: noteToPayer,
                amount: amount,
                finalCapture: finalCapture,
                paymentInstruction: paymentInstruction,
                softDescriptor: softDescriptor
            )
        ).body
    }

    public func reauthorize(
        amount: PayPal.Money? = nil,
        payPalRequestId: String? = nil,
        prefer: String? = nil,
        payPalAuthAssertion: String? = nil
    ) async throws(PayPal.Failure) -> PayPal.AuthorizationDetails {
        try await self.contract.v2.payments.authorizations.reauthorize(
            authorizationId: self.authorizationId,
            PayPalContracts.API.V2.Payments.Authorizations.Request.ReauthorizeHeaders(payPalRequestId: payPalRequestId, prefer: prefer, payPalAuthAssertion: payPalAuthAssertion),
            PayPalContracts.API.V2.Payments.Authorizations.Request.Reauthorize(amount: amount)
        ).body
    }

    public func void(payPalAuthAssertion: String? = nil, payPalRequestId: String? = nil, prefer: String? = nil) async throws(PayPal.Failure) -> PayPal.AuthorizationDetails? {
        try await self.contract.v2.payments.authorizations.void(
            authorizationId: self.authorizationId,
            PayPalContracts.API.V2.Payments.Authorizations.Request.VoidHeaders(payPalAuthAssertion: payPalAuthAssertion, payPalRequestId: payPalRequestId, prefer: prefer)
        ).body
    }

    public func captureReply(
        invoiceId: String? = nil,
        noteToPayer: String? = nil,
        amount: PayPal.Money? = nil,
        finalCapture: Bool? = nil,
        paymentInstruction: PayPalContracts.API.V2.Payments.Authorizations.Request.Capture.PaymentInstruction? = nil,
        softDescriptor: String? = nil,
        payPalRequestId: String? = nil,
        prefer: String? = nil,
        payPalAuthAssertion: String? = nil
    ) async throws(PayPal.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, PayPal.CaptureDetails> {
        try await self.contract.v2.payments.authorizations.capture(
            authorizationId: self.authorizationId,
            PayPalContracts.API.V2.Payments.Authorizations.Request.CaptureHeaders(payPalRequestId: payPalRequestId, prefer: prefer, payPalAuthAssertion: payPalAuthAssertion),
            PayPalContracts.API.V2.Payments.Authorizations.Request.Capture(
                invoiceId: invoiceId,
                noteToPayer: noteToPayer,
                amount: amount,
                finalCapture: finalCapture,
                paymentInstruction: paymentInstruction,
                softDescriptor: softDescriptor
            )
        )
    }

    public func reauthorizeReply(
        amount: PayPal.Money? = nil,
        payPalRequestId: String? = nil,
        prefer: String? = nil,
        payPalAuthAssertion: String? = nil
    ) async throws(PayPal.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, PayPal.AuthorizationDetails> {
        try await self.contract.v2.payments.authorizations.reauthorize(
            authorizationId: self.authorizationId,
            PayPalContracts.API.V2.Payments.Authorizations.Request.ReauthorizeHeaders(payPalRequestId: payPalRequestId, prefer: prefer, payPalAuthAssertion: payPalAuthAssertion),
            PayPalContracts.API.V2.Payments.Authorizations.Request.Reauthorize(amount: amount)
        )
    }

    public func voidReply(
        payPalAuthAssertion: String? = nil,
        payPalRequestId: String? = nil,
        prefer: String? = nil
    ) async throws(PayPal.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, PayPal.AuthorizationDetails?> {
        try await self.contract.v2.payments.authorizations.void(
            authorizationId: self.authorizationId,
            PayPalContracts.API.V2.Payments.Authorizations.Request.VoidHeaders(payPalAuthAssertion: payPalAuthAssertion, payPalRequestId: payPalRequestId, prefer: prefer)
        )
    }
}
