public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPalContracts.API.V1.Notifications {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct VerifyWebhookSignature: VerifyWebhookSignature.Interface, Sendable {
        public protocol Interface {
            func verify(_ request: PayPalContracts.API.V1.Notifications.VerifyWebhookSignature.Request.Verify) async throws(PayPal.Failure) -> PayPal.VerifyWebhookSignatureResponse
        }
    }
}

extension PayPalContracts.API.V1.Notifications.VerifyWebhookSignature: HTTP.Interface {}

extension PayPalContracts.API.V1.Notifications.VerifyWebhookSignature.Verify: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/notifications/verify-webhook-signature"
        HTTP.Body.json(PayPalContracts.API.V1.Notifications.VerifyWebhookSignature.Request.Verify.self)
    }
}

extension PayPalContracts.API.V1.Notifications.VerifyWebhookSignature {
    public enum Request {}
}

extension PayPalContracts.API.V1.Notifications.VerifyWebhookSignature.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Verify: Hashable, Sendable, JSON.Coded {
        public var authAlgo: String
        public var certUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var transmissionId: String
        public var transmissionSig: String
        public var transmissionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var webhookId: String
        public var webhookEvent: PayPal.Event

        public init(
            authAlgo: String,
            certUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            transmissionId: String,
            transmissionSig: String,
            transmissionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            webhookId: String,
            webhookEvent: PayPal.Event
        ) {
            self.authAlgo = authAlgo
            self.certUrl = certUrl
            self.transmissionId = transmissionId
            self.transmissionSig = transmissionSig
            self.transmissionTime = transmissionTime
            self.webhookId = webhookId
            self.webhookEvent = webhookEvent
        }
    }
}
