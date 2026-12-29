import Coder_Macros
public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Level3CardProcessingData: Hashable, Sendable, JSON.Coded {
        public var shippingAmount: PayPal.Money?
        public var dutyAmount: PayPal.Money?
        public var discountAmount: PayPal.Money?
        public var shippingAddress: PayPal.Level3CardProcessingData.ShippingAddress?
        public var shipsFromPostalCode: String?
        public var lineItems: [PayPal.LineItem]?

        public init(
            shippingAmount: PayPal.Money? = nil,
            dutyAmount: PayPal.Money? = nil,
            discountAmount: PayPal.Money? = nil,
            shippingAddress: PayPal.Level3CardProcessingData.ShippingAddress? = nil,
            shipsFromPostalCode: String? = nil,
            lineItems: [PayPal.LineItem]? = nil
        ) {
            self.shippingAmount = shippingAmount
            self.dutyAmount = dutyAmount
            self.discountAmount = discountAmount
            self.shippingAddress = shippingAddress
            self.shipsFromPostalCode = shipsFromPostalCode
            self.lineItems = lineItems
        }
    }
}

extension PayPal.Level3CardProcessingData.ShippingAddress {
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

extension PayPal.Level3CardProcessingData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShippingAddress: Hashable, Sendable, JSON.Coded {
        public var countryCode: String
        @Named("address_line_1")
        public var addressLine1: String?
        @Named("address_line_2")
        public var addressLine2: String?
        @Named("address_line_3")
        public var addressLine3: String?
        @Named("admin_area_4")
        public var adminArea4: String?
        @Named("admin_area_3")
        public var adminArea3: String?
        @Named("admin_area_2")
        public var adminArea2: String?
        @Named("admin_area_1")
        public var adminArea1: String?
        public var postalCode: String?
        public var addressDetails: PayPal.Level3CardProcessingData.ShippingAddress.AddressDetails?

        public init(
            countryCode: String,
            addressLine1: String? = nil,
            addressLine2: String? = nil,
            addressLine3: String? = nil,
            adminArea4: String? = nil,
            adminArea3: String? = nil,
            adminArea2: String? = nil,
            adminArea1: String? = nil,
            postalCode: String? = nil,
            addressDetails: PayPal.Level3CardProcessingData.ShippingAddress.AddressDetails? = nil
        ) {
            self.countryCode = countryCode
            self.addressLine1 = addressLine1
            self.addressLine2 = addressLine2
            self.addressLine3 = addressLine3
            self.adminArea4 = adminArea4
            self.adminArea3 = adminArea3
            self.adminArea2 = adminArea2
            self.adminArea1 = adminArea1
            self.postalCode = postalCode
            self.addressDetails = addressDetails
        }
    }
}
