#if HTTPClient
    public import IETF_RFC_3986
    public import Pay_Pal

    extension PayPal {
        @frozen public enum Environment: Hashable, Sendable {
            case sandbox
            case live
        }
    }

    extension PayPal.Environment {
        public var origin: IETF.RFC.`3986`.URI {
            switch self {
            case .sandbox: IETF.RFC.`3986`.URI(unchecked: "https://api-m.sandbox.paypal.com")
            case .live: IETF.RFC.`3986`.URI(unchecked: "https://api-m.paypal.com")
            }
        }
    }
#endif
