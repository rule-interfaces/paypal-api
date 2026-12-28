import Coder_Macros
public import JSON
public import JSON_Macros
public import PayPal_Types_1

extension PayPal.Failure {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        public var name: String?
        public var message: String?
        public var details: [PayPal.Failure.Explanation.Detail]?
        @Named("debug_id")
        public var trace: String?
        public var error: String?
        @Named("error_description")
        public var errorDescription: String?

        public init(
            name: String? = nil,
            message: String? = nil,
            details: [PayPal.Failure.Explanation.Detail]? = nil,
            trace: String? = nil,
            error: String? = nil,
            errorDescription: String? = nil
        ) {
            self.name = name
            self.message = message
            self.details = details
            self.trace = trace
            self.error = error
            self.errorDescription = errorDescription
        }
    }
}

extension PayPal.Failure.Explanation {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Detail: JSON.Coded, Hashable, Sendable {
        public var issue: String?

        public init(issue: String? = nil) {
            self.issue = issue
        }
    }
}

extension PayPal.Failure.Explanation {
    public var code: String? { name ?? error }

    public var reason: String? { message ?? errorDescription }

    public var issues: [String] { (details ?? []).compactMap(\.issue) }
}
