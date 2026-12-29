public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrackerItem: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var quantity: String?
        public var sku: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var imageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var upc: PayPal.UniversalProductCode?

        public init(
            name: String? = nil,
            quantity: String? = nil,
            sku: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            imageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            upc: PayPal.UniversalProductCode? = nil
        ) {
            self.name = name
            self.quantity = quantity
            self.sku = sku
            self.url = url
            self.imageUrl = imageUrl
            self.upc = upc
        }
    }
}
