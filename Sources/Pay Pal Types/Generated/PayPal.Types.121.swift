public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrackingError: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var message: String
        public var debugId: String
        public var informationLink: String?
        public var details: [PayPal.TrackingErrorDetail]?
        public var links: [PayPal.TrackingRequestLink]?

        public init(name: String, message: String, debugId: String, informationLink: String? = nil, details: [PayPal.TrackingErrorDetail]? = nil, links: [PayPal.TrackingRequestLink]? = nil) {
            self.name = name
            self.message = message
            self.debugId = debugId
            self.informationLink = informationLink
            self.details = details
            self.links = links
        }
    }
}
