public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoiceConnectionDetails: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var connectionStatus: [PayPal.Connections]?

        public init(id: String? = nil, connectionStatus: [PayPal.Connections]? = nil) {
            self.id = id
            self.connectionStatus = connectionStatus
        }
    }
}
