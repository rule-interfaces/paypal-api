import Coder_Macros
public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VenmoWalletResponse: Hashable, Sendable, JSON.Coded {
        public var emailAddress: String?
        public var accountId: String?
        public var userName: String?
        public var name: PayPal.VenmoWalletResponse.Name?
        public var phoneNumber: PayPal.PhoneNumber?
        public var address: PayPal.VenmoWalletResponse.Address?
        public var returnFlow: PayPal.VenmoWalletResponse.ReturnFlow?
        public var attributes: PayPal.VenmoWalletAttributesResponse?

        @inline(never)
        public init(
            emailAddress: String? = nil,
            accountId: String? = nil,
            userName: String? = nil,
            name: PayPal.VenmoWalletResponse.Name? = nil,
            phoneNumber: PayPal.PhoneNumber? = nil,
            address: PayPal.VenmoWalletResponse.Address? = nil,
            returnFlow: PayPal.VenmoWalletResponse.ReturnFlow? = nil,
            attributes: PayPal.VenmoWalletAttributesResponse? = nil
        ) {
            self.emailAddress = emailAddress
            self.accountId = accountId
            self.userName = userName
            self.name = name
            self.phoneNumber = phoneNumber
            self.address = address
            self.returnFlow = returnFlow
            self.attributes = attributes
        }
    }
}

extension PayPal.VenmoWalletResponse.Address {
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

extension PayPal.VenmoWalletResponse.ReturnFlow {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTO": .auto
            case "MANUAL": .manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "AUTO"
        case .manual: "MANUAL"
        case .other(let value): value
        }
    }
}

extension PayPal.VenmoWalletResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Name: Hashable, Sendable, JSON.Coded {
        public var prefix: String?
        public var givenName: String?
        public var surname: String?
        public var middleName: String?
        public var suffix: String?
        public var fullName: String?

        public init(prefix: String? = nil, givenName: String? = nil, surname: String? = nil, middleName: String? = nil, suffix: String? = nil, fullName: String? = nil) {
            self.prefix = prefix
            self.givenName = givenName
            self.surname = surname
            self.middleName = middleName
            self.suffix = suffix
            self.fullName = fullName
        }
    }
}

extension PayPal.VenmoWalletResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Address: Hashable, Sendable, JSON.Coded {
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
        public var addressDetails: PayPal.VenmoWalletResponse.Address.AddressDetails?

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
            addressDetails: PayPal.VenmoWalletResponse.Address.AddressDetails? = nil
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

extension PayPal.VenmoWalletResponse {
    public enum ReturnFlow: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case manual
        case other(String)
    }
}
