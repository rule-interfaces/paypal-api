public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Presentation: Hashable, Sendable, JSON.Coded {
        public var brandName: String?
        public var logoImage: String?
        public var localeCode: String?

        public init(brandName: String? = nil, logoImage: String? = nil, localeCode: String? = nil) {
            self.brandName = brandName
            self.logoImage = logoImage
            self.localeCode = localeCode
        }
    }
}
