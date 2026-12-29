import Coder_Macros
public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaypalWalletResponse: Hashable, Sendable, JSON.Coded {
        public var emailAddress: String?
        public var accountId: String?
        public var accountStatus: PayPal.PaypalWalletResponse.AccountStatus?
        public var name: PayPal.PaypalWalletResponse.Name?
        public var phoneType: PayPal.PaypalWalletResponse.PhoneType?
        public var phoneNumber: PayPal.PhoneNumber?
        public var birthDate: String?
        public var businessName: String?
        public var taxInfo: PayPal.TaxInfo?
        public var address: PayPal.PaypalWalletResponse.Address?
        public var attributes: PayPal.PaypalWalletAttributesResponse?
        public var storedCredential: PayPal.PaypalWalletStoredCredential?
        public var experienceStatus: PayPal.PaypalWalletResponse.ExperienceStatus?

        @inline(never)
        public init(
            emailAddress: String? = nil,
            accountId: String? = nil,
            accountStatus: PayPal.PaypalWalletResponse.AccountStatus? = nil,
            name: PayPal.PaypalWalletResponse.Name? = nil,
            phoneType: PayPal.PaypalWalletResponse.PhoneType? = nil,
            phoneNumber: PayPal.PhoneNumber? = nil,
            birthDate: String? = nil,
            businessName: String? = nil,
            taxInfo: PayPal.TaxInfo? = nil,
            address: PayPal.PaypalWalletResponse.Address? = nil,
            attributes: PayPal.PaypalWalletAttributesResponse? = nil,
            storedCredential: PayPal.PaypalWalletStoredCredential? = nil,
            experienceStatus: PayPal.PaypalWalletResponse.ExperienceStatus? = nil
        ) {
            self.emailAddress = emailAddress
            self.accountId = accountId
            self.accountStatus = accountStatus
            self.name = name
            self.phoneType = phoneType
            self.phoneNumber = phoneNumber
            self.birthDate = birthDate
            self.businessName = businessName
            self.taxInfo = taxInfo
            self.address = address
            self.attributes = attributes
            self.storedCredential = storedCredential
            self.experienceStatus = experienceStatus
        }
    }
}

extension PayPal.PaypalWalletResponse.AccountStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VERIFIED": .verified
            case "UNVERIFIED": .unverified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .verified: "VERIFIED"
        case .unverified: "UNVERIFIED"
        case .other(let value): value
        }
    }
}

extension PayPal.PaypalWalletResponse.PhoneType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FAX": .fax
            case "HOME": .home
            case "MOBILE": .mobile
            case "OTHER": .other
            case "PAGER": .pager
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fax: "FAX"
        case .home: "HOME"
        case .mobile: "MOBILE"
        case .other: "OTHER"
        case .pager: "PAGER"
        case .otherValue(let value): value
        }
    }
}

extension PayPal.PaypalWalletResponse.Address {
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

extension PayPal.PaypalWalletResponse.ExperienceStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NOT_STARTED": .notStarted
            case "IN_PROGRESS": .inProgress
            case "CANCELED": .canceled
            case "APPROVED": .approved
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notStarted: "NOT_STARTED"
        case .inProgress: "IN_PROGRESS"
        case .canceled: "CANCELED"
        case .approved: "APPROVED"
        case .other(let value): value
        }
    }
}

extension PayPal.PaypalWalletResponse {
    public enum AccountStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case verified
        case unverified
        case other(String)
    }
}

extension PayPal.PaypalWalletResponse {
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

extension PayPal.PaypalWalletResponse {
    public enum PhoneType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fax
        case home
        case mobile
        case other
        case pager
        case otherValue(String)
    }
}

extension PayPal.PaypalWalletResponse {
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
        public var addressDetails: PayPal.PaypalWalletResponse.Address.AddressDetails?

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
            addressDetails: PayPal.PaypalWalletResponse.Address.AddressDetails? = nil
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

extension PayPal.PaypalWalletResponse {
    public enum ExperienceStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notStarted
        case inProgress
        case canceled
        case approved
        case other(String)
    }
}
