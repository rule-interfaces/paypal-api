public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrackingInfo: Hashable, Sendable, JSON.Coded {
        public var carrierName: String
        public var trackingNumber: String
        public var carrierNameOther: String?
        public var trackingUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(carrierName: String, trackingNumber: String, carrierNameOther: String? = nil, trackingUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.carrierName = carrierName
            self.trackingNumber = trackingNumber
            self.carrierNameOther = carrierNameOther
            self.trackingUrl = trackingUrl
        }
    }
}
