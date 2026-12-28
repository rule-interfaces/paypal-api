public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvidenceInfo: Hashable, Sendable, JSON.Coded {
        public var trackingInfo: [PayPal.TrackingInfo]?
        public var refundIds: [String]?

        public init(trackingInfo: [PayPal.TrackingInfo]? = nil, refundIds: [String]? = nil) {
            self.trackingInfo = trackingInfo
            self.refundIds = refundIds
        }
    }
}
