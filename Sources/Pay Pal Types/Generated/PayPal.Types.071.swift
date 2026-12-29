public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebProfile: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var id: String?
        public var temporary: Bool?
        public var flowConfig: PayPal.FlowConfig?
        public var inputFields: PayPal.InputFields?
        public var presentation: PayPal.Presentation?

        public init(name: String, id: String? = nil, temporary: Bool? = nil, flowConfig: PayPal.FlowConfig? = nil, inputFields: PayPal.InputFields? = nil, presentation: PayPal.Presentation? = nil) {
            self.name = name
            self.id = id
            self.temporary = temporary
            self.flowConfig = flowConfig
            self.inputFields = inputFields
            self.presentation = presentation
        }
    }
}
