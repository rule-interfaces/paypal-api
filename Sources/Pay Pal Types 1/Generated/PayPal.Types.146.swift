public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequestLinkSchema: Hashable, Sendable, JSON.Coded {
        @Named("additionalItems")
        public var additionalItems: JSON?
        public var dependencies: JSON?
        public var items: JSON?
        public var definitions: JSON?
        @Named("patternProperties")
        public var patternProperties: JSON?
        public var properties: JSON?
        @Named("allOf")
        public var allOf: [JSON]?
        @Named("anyOf")
        public var anyOf: [JSON]?
        @Named("oneOf")
        public var oneOf: [JSON]?
        public var not: JSON?
        public var links: [JSON]?
        @Named("fragmentResolution")
        public var fragmentResolution: String?
        public var media: PayPal.RequestLinkSchema.Media?
        @Named("pathStart")
        public var pathStart: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            additionalItems: JSON? = nil,
            dependencies: JSON? = nil,
            items: JSON? = nil,
            definitions: JSON? = nil,
            patternProperties: JSON? = nil,
            properties: JSON? = nil,
            allOf: [JSON]? = nil,
            anyOf: [JSON]? = nil,
            oneOf: [JSON]? = nil,
            not: JSON? = nil,
            links: [JSON]? = nil,
            fragmentResolution: String? = nil,
            media: PayPal.RequestLinkSchema.Media? = nil,
            pathStart: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.additionalItems = additionalItems
            self.dependencies = dependencies
            self.items = items
            self.definitions = definitions
            self.patternProperties = patternProperties
            self.properties = properties
            self.allOf = allOf
            self.anyOf = anyOf
            self.oneOf = oneOf
            self.not = not
            self.links = links
            self.fragmentResolution = fragmentResolution
            self.media = media
            self.pathStart = pathStart
        }
    }
}

extension PayPal.RequestLinkSchema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Media: Hashable, Sendable, JSON.Coded {
        public var type: String?
        @Named("binaryEncoding")
        public var binaryEncoding: String?

        public init(type: String? = nil, binaryEncoding: String? = nil) {
            self.type = type
            self.binaryEncoding = binaryEncoding
        }
    }
}
