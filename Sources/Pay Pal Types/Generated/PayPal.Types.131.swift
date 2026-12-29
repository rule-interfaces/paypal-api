import Coder_Macros
public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GooglePayCardResponse: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var lastDigits: String?
        public var type: PayPal.GooglePayCardResponse.TypeValue?
        public var brand: PayPal.GooglePayCardResponse.Brand?
        public var billingAddress: PayPal.GooglePayCardResponse.BillingAddress?
        public var authenticationResult: PayPal.AuthenticationResponse?

        public init(
            name: String? = nil,
            lastDigits: String? = nil,
            type: PayPal.GooglePayCardResponse.TypeValue? = nil,
            brand: PayPal.GooglePayCardResponse.Brand? = nil,
            billingAddress: PayPal.GooglePayCardResponse.BillingAddress? = nil,
            authenticationResult: PayPal.AuthenticationResponse? = nil
        ) {
            self.name = name
            self.lastDigits = lastDigits
            self.type = type
            self.brand = brand
            self.billingAddress = billingAddress
            self.authenticationResult = authenticationResult
        }
    }
}

extension PayPal.GooglePayCardResponse.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CREDIT": .credit
            case "DEBIT": .debit
            case "PREPAID": .prepaid
            case "STORE": .store
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .credit: "CREDIT"
        case .debit: "DEBIT"
        case .prepaid: "PREPAID"
        case .store: "STORE"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension PayPal.GooglePayCardResponse.Brand {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VISA": .visa
            case "MASTERCARD": .mastercard
            case "DISCOVER": .discover
            case "AMEX": .amex
            case "SOLO": .solo
            case "JCB": .jcb
            case "STAR": .star
            case "DELTA": .delta
            case "SWITCH": .`switch`
            case "MAESTRO": .maestro
            case "CB_NATIONALE": .cbNationale
            case "CONFIGOGA": .configoga
            case "CONFIDIS": .confidis
            case "ELECTRON": .electron
            case "CETELEM": .cetelem
            case "CHINA_UNION_PAY": .chinaUnionPay
            case "DINERS": .diners
            case "ELO": .elo
            case "HIPER": .hiper
            case "HIPERCARD": .hipercard
            case "RUPAY": .rupay
            case "GE": .ge
            case "SYNCHRONY": .synchrony
            case "EFTPOS": .eftpos
            case "CARTE_BANCAIRE": .carteBancaire
            case "STAR_ACCESS": .starAccess
            case "PULSE": .pulse
            case "NYCE": .nyce
            case "ACCEL": .accel
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .visa: "VISA"
        case .mastercard: "MASTERCARD"
        case .discover: "DISCOVER"
        case .amex: "AMEX"
        case .solo: "SOLO"
        case .jcb: "JCB"
        case .star: "STAR"
        case .delta: "DELTA"
        case .`switch`: "SWITCH"
        case .maestro: "MAESTRO"
        case .cbNationale: "CB_NATIONALE"
        case .configoga: "CONFIGOGA"
        case .confidis: "CONFIDIS"
        case .electron: "ELECTRON"
        case .cetelem: "CETELEM"
        case .chinaUnionPay: "CHINA_UNION_PAY"
        case .diners: "DINERS"
        case .elo: "ELO"
        case .hiper: "HIPER"
        case .hipercard: "HIPERCARD"
        case .rupay: "RUPAY"
        case .ge: "GE"
        case .synchrony: "SYNCHRONY"
        case .eftpos: "EFTPOS"
        case .carteBancaire: "CARTE_BANCAIRE"
        case .starAccess: "STAR_ACCESS"
        case .pulse: "PULSE"
        case .nyce: "NYCE"
        case .accel: "ACCEL"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension PayPal.GooglePayCardResponse.BillingAddress {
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

extension PayPal.GooglePayCardResponse {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case credit
        case debit
        case prepaid
        case store
        case unknown
        case other(String)
    }
}

extension PayPal.GooglePayCardResponse {
    public enum Brand: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case visa
        case mastercard
        case discover
        case amex
        case solo
        case jcb
        case star
        case delta
        case `switch`
        case maestro
        case cbNationale
        case configoga
        case confidis
        case electron
        case cetelem
        case chinaUnionPay
        case diners
        case elo
        case hiper
        case hipercard
        case rupay
        case ge
        case synchrony
        case eftpos
        case carteBancaire
        case starAccess
        case pulse
        case nyce
        case accel
        case unknown
        case other(String)
    }
}

extension PayPal.GooglePayCardResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingAddress: Hashable, Sendable, JSON.Coded {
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
        public var addressDetails: PayPal.GooglePayCardResponse.BillingAddress.AddressDetails?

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
            addressDetails: PayPal.GooglePayCardResponse.BillingAddress.AddressDetails? = nil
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
