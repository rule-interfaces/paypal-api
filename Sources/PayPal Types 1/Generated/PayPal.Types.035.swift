public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Event: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var resourceType: String?
        public var eventVersion: String?
        public var eventType: String?
        public var summary: String?
        public var resourceVersion: String?
        public var resource: JSON?
        public var links: [PayPal.VaultLinkDescription]?

        public init(
            id: String? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            resourceType: String? = nil,
            eventVersion: String? = nil,
            eventType: String? = nil,
            summary: String? = nil,
            resourceVersion: String? = nil,
            resource: JSON? = nil,
            links: [PayPal.VaultLinkDescription]? = nil
        ) {
            self.id = id
            self.createTime = createTime
            self.resourceType = resourceType
            self.eventVersion = eventVersion
            self.eventType = eventType
            self.summary = summary
            self.resourceVersion = resourceVersion
            self.resource = resource
            self.links = links
        }
    }
}
