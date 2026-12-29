import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPalContracts.API.V2.Checkout.Orders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OrderUpdateCallback: OrderUpdateCallback.Interface, Sendable {
        public protocol Interface {
            func create(_ request: PayPalContracts.API.V2.Checkout.Orders.OrderUpdateCallback.Request.Create) async throws(PayPal.Failure) -> PayPal.OrderUpdateCallbackResponse
        }
    }
}

extension PayPalContracts.API.V2.Checkout.Orders.OrderUpdateCallback: HTTP.Interface {}

extension PayPalContracts.API.V2.Checkout.Orders.OrderUpdateCallback.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/checkout/orders/order-update-callback"
        HTTP.Body.json(PayPalContracts.API.V2.Checkout.Orders.OrderUpdateCallback.Request.Create.self)
    }
}

extension PayPalContracts.API.V2.Checkout.Orders.OrderUpdateCallback {
    public enum Request {}
}

extension PayPalContracts.API.V2.Checkout.Orders.OrderUpdateCallback.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var purchaseUnits: [PayPal.PurchaseUnitRequest]
        public var id: String?
        public var shippingAddress: PayPalContracts.API.V2.Checkout.Orders.OrderUpdateCallback.Request.Create.ShippingAddress?
        public var shippingOption: PayPalContracts.API.V2.Checkout.Orders.OrderUpdateCallback.Request.Create.ShippingOption?

        public init(
            purchaseUnits: [PayPal.PurchaseUnitRequest],
            id: String? = nil,
            shippingAddress: PayPalContracts.API.V2.Checkout.Orders.OrderUpdateCallback.Request.Create.ShippingAddress? = nil,
            shippingOption: PayPalContracts.API.V2.Checkout.Orders.OrderUpdateCallback.Request.Create.ShippingOption? = nil
        ) {
            self.purchaseUnits = purchaseUnits
            self.id = id
            self.shippingAddress = shippingAddress
            self.shippingOption = shippingOption
        }
    }
}

extension PayPalContracts.API.V2.Checkout.Orders.OrderUpdateCallback.Request.Create.ShippingAddress {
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

extension PayPalContracts.API.V2.Checkout.Orders.OrderUpdateCallback.Request.Create.ShippingOption.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SHIPPING": .shipping
            case "PICKUP": .pickup
            case "PICKUP_IN_STORE": .pickupInStore
            case "PICKUP_FROM_PERSON": .pickupFromPerson
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .shipping: "SHIPPING"
        case .pickup: "PICKUP"
        case .pickupInStore: "PICKUP_IN_STORE"
        case .pickupFromPerson: "PICKUP_FROM_PERSON"
        case .other(let value): value
        }
    }
}

extension PayPalContracts.API.V2.Checkout.Orders.OrderUpdateCallback.Request.Create.ShippingOption {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case shipping
        case pickup
        case pickupInStore
        case pickupFromPerson
        case other(String)
    }
}

extension PayPalContracts.API.V2.Checkout.Orders.OrderUpdateCallback.Request.Create {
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
        public var addressDetails: PayPalContracts.API.V2.Checkout.Orders.OrderUpdateCallback.Request.Create.ShippingAddress.AddressDetails?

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
            addressDetails: PayPalContracts.API.V2.Checkout.Orders.OrderUpdateCallback.Request.Create.ShippingAddress.AddressDetails? = nil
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

extension PayPalContracts.API.V2.Checkout.Orders.OrderUpdateCallback.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShippingOption: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var label: String
        public var selected: Bool
        public var type: PayPalContracts.API.V2.Checkout.Orders.OrderUpdateCallback.Request.Create.ShippingOption.TypeValue?
        public var amount: PayPal.Money?

        public init(
            id: String,
            label: String,
            selected: Bool,
            type: PayPalContracts.API.V2.Checkout.Orders.OrderUpdateCallback.Request.Create.ShippingOption.TypeValue? = nil,
            amount: PayPal.Money? = nil
        ) {
            self.id = id
            self.label = label
            self.selected = selected
            self.type = type
            self.amount = amount
        }
    }
}
