public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Webhook: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var eventTypes: [PayPal.EventType]
        public var id: String?
        public var links: [PayPal.VaultLinkDescription]?

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, eventTypes: [PayPal.EventType], id: String? = nil, links: [PayPal.VaultLinkDescription]? = nil) {
            self.url = url
            self.eventTypes = eventTypes
            self.id = id
            self.links = links
        }
    }
}
