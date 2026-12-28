public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressDetails: Hashable, Sendable, JSON.Coded {
        public var streetNumber: String?
        public var streetName: String?
        public var streetType: String?
        public var deliveryService: String?
        public var buildingName: String?
        public var subBuilding: String?

        public init(streetNumber: String? = nil, streetName: String? = nil, streetType: String? = nil, deliveryService: String? = nil, buildingName: String? = nil, subBuilding: String? = nil) {
            self.streetNumber = streetNumber
            self.streetName = streetName
            self.streetType = streetType
            self.deliveryService = deliveryService
            self.buildingName = buildingName
            self.subBuilding = subBuilding
        }
    }
}
