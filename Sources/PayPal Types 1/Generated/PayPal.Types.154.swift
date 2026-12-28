public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppSwitchContext: Hashable, Sendable, JSON.Coded {
        public var nativeApp: PayPal.NativeAppContext?
        public var mobileWeb: PayPal.MobileWebContext?

        public init(nativeApp: PayPal.NativeAppContext? = nil, mobileWeb: PayPal.MobileWebContext? = nil) {
            self.nativeApp = nativeApp
            self.mobileWeb = mobileWeb
        }
    }
}
