import Coder_Macros
public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal.Failure.Explanation {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Detail: JSON.Coded, Hashable, Sendable {
        public var issue: String?

        public init(issue: String? = nil) {
            self.issue = issue
        }
    }
}
