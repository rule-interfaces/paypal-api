public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VerifyWebhookSignatureResponse: Hashable, Sendable, JSON.Coded {
        public var verificationStatus: PayPal.VerifyWebhookSignatureResponse.VerificationStatus

        public init(verificationStatus: PayPal.VerifyWebhookSignatureResponse.VerificationStatus) {
            self.verificationStatus = verificationStatus
        }
    }
}

extension PayPal.VerifyWebhookSignatureResponse.VerificationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SUCCESS": .success
            case "FAILURE": .failure
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .success: "SUCCESS"
        case .failure: "FAILURE"
        case .other(let value): value
        }
    }
}

extension PayPal.VerifyWebhookSignatureResponse {
    public enum VerificationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case failure
        case other(String)
    }
}
