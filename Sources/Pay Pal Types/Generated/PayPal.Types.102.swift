public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationDetails: Hashable, Sendable, JSON.Coded {
        public var classicApiIntegration: JSON?
        public var restApiIntegration: PayPal.RestApiIntegration?

        public init(classicApiIntegration: JSON? = nil, restApiIntegration: PayPal.RestApiIntegration? = nil) {
            self.classicApiIntegration = classicApiIntegration
            self.restApiIntegration = restApiIntegration
        }
    }
}
