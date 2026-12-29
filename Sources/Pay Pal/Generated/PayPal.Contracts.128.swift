public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPal.Path.V1.Notifications {
    public struct VerifyWebhookSignature: Sendable {
        package let contract: PayPalContracts.API
    }
}

extension PayPal.Path.V1.Notifications {
    public var verifyWebhookSignature: PayPal.Path.V1.Notifications.VerifyWebhookSignature { .init(contract: contract) }
}

extension PayPal.Path.V1.Notifications.VerifyWebhookSignature {
    public func verify(
        authAlgo: String,
        certUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        transmissionId: String,
        transmissionSig: String,
        transmissionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        webhookId: String,
        webhookEvent: PayPal.Event
    ) async throws(PayPal.Failure) -> PayPal.VerifyWebhookSignatureResponse {
        try await self.contract.v1.notifications.verifyWebhookSignature.verify(
            PayPalContracts.API.V1.Notifications.VerifyWebhookSignature.Request.Verify(
                authAlgo: authAlgo,
                certUrl: certUrl,
                transmissionId: transmissionId,
                transmissionSig: transmissionSig,
                transmissionTime: transmissionTime,
                webhookId: webhookId,
                webhookEvent: webhookEvent
            )
        )
    }
}
