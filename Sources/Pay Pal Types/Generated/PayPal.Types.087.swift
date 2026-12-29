import Coder_Macros
public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplePayDecryptedTokenData: Hashable, Sendable, JSON.Coded {
        public var tokenizedCard: PayPal.ApplePayDecryptedTokenData.TokenizedCard
        public var transactionAmount: PayPal.Money?
        public var deviceManufacturerId: String?
        public var paymentDataType: PayPal.ApplePayDecryptedTokenData.PaymentDataType?
        public var paymentData: PayPal.ApplePayPaymentData?

        @inline(never)
        public init(
            tokenizedCard: PayPal.ApplePayDecryptedTokenData.TokenizedCard,
            transactionAmount: PayPal.Money? = nil,
            deviceManufacturerId: String? = nil,
            paymentDataType: PayPal.ApplePayDecryptedTokenData.PaymentDataType? = nil,
            paymentData: PayPal.ApplePayPaymentData? = nil
        ) {
            self.tokenizedCard = tokenizedCard
            self.transactionAmount = transactionAmount
            self.deviceManufacturerId = deviceManufacturerId
            self.paymentDataType = paymentDataType
            self.paymentData = paymentData
        }
    }
}

extension PayPal.ApplePayDecryptedTokenData.TokenizedCard.CardType {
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

extension PayPal.ApplePayDecryptedTokenData.TokenizedCard.TypeValue {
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

extension PayPal.ApplePayDecryptedTokenData.TokenizedCard.Brand {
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

extension PayPal.ApplePayDecryptedTokenData.TokenizedCard.BillingAddress {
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

extension PayPal.ApplePayDecryptedTokenData.TokenizedCard {
    public enum CardType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension PayPal.ApplePayDecryptedTokenData.TokenizedCard {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case credit
        case debit
        case prepaid
        case store
        case unknown
        case other(String)
    }
}

extension PayPal.ApplePayDecryptedTokenData.TokenizedCard {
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

extension PayPal.ApplePayDecryptedTokenData.TokenizedCard {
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
        public var addressDetails: PayPal.ApplePayDecryptedTokenData.TokenizedCard.BillingAddress.AddressDetails?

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
            addressDetails: PayPal.ApplePayDecryptedTokenData.TokenizedCard.BillingAddress.AddressDetails? = nil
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

extension PayPal.ApplePayDecryptedTokenData.PaymentDataType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "3DSECURE": ._3Dsecure
            case "EMV": .emv
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._3Dsecure: "3DSECURE"
        case .emv: "EMV"
        case .other(let value): value
        }
    }
}

extension PayPal.ApplePayDecryptedTokenData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenizedCard: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var number: String?
        public var expiry: String?
        public var securityCode: String?
        public var lastDigits: String?
        public var cardType: PayPal.ApplePayDecryptedTokenData.TokenizedCard.CardType?
        public var type: PayPal.ApplePayDecryptedTokenData.TokenizedCard.TypeValue?
        public var brand: PayPal.ApplePayDecryptedTokenData.TokenizedCard.Brand?
        public var billingAddress: PayPal.ApplePayDecryptedTokenData.TokenizedCard.BillingAddress?
        public var attributes: PayPal.CardAttributes?

        @inline(never)
        public init(
            id: String? = nil,
            name: String? = nil,
            number: String? = nil,
            expiry: String? = nil,
            securityCode: String? = nil,
            lastDigits: String? = nil,
            cardType: PayPal.ApplePayDecryptedTokenData.TokenizedCard.CardType? = nil,
            type: PayPal.ApplePayDecryptedTokenData.TokenizedCard.TypeValue? = nil,
            brand: PayPal.ApplePayDecryptedTokenData.TokenizedCard.Brand? = nil,
            billingAddress: PayPal.ApplePayDecryptedTokenData.TokenizedCard.BillingAddress? = nil,
            attributes: PayPal.CardAttributes? = nil
        ) {
            self.id = id
            self.name = name
            self.number = number
            self.expiry = expiry
            self.securityCode = securityCode
            self.lastDigits = lastDigits
            self.cardType = cardType
            self.type = type
            self.brand = brand
            self.billingAddress = billingAddress
            self.attributes = attributes
        }
    }
}

extension PayPal.ApplePayDecryptedTokenData {
    public enum PaymentDataType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _3Dsecure
        case emv
        case other(String)
    }
}
