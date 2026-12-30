import Coder_Macros
public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1
public import Product_Macro

extension PayPal.Failure {
    @Coded(keys: .snake, nulls: .omitted)
    @Memberwise
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        public var name: String?
        public var message: String?
        public var details: [PayPal.Failure.Explanation.Detail]?
        @Named("debug_id")
        public var trace: String? = nil
        public var error: String?
        @Named("error_description")
        public var errorDescription: String? = nil
    }
}

extension PayPal.Failure.Explanation {
    public var code: String? { name ?? error }

    public var reason: String? { message ?? errorDescription }

    public var issues: [String] { (details ?? []).compactMap(\.issue) }
}
