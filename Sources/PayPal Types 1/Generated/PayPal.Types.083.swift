public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileReference: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var referenceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var contentType: String?
        public var createTime: String?
        public var size: String?

        public init(id: String? = nil, referenceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, contentType: String? = nil, createTime: String? = nil, size: String? = nil) {
            self.id = id
            self.referenceUrl = referenceUrl
            self.contentType = contentType
            self.createTime = createTime
            self.size = size
        }
    }
}
