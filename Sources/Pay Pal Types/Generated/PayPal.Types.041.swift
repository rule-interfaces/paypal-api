import Coder_Macros
public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetupTokenResponse: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var customer: PayPal.SetupTokenResponse.Customer?
        public var status: PayPal.SetupTokenResponse.Status?
        public var paymentSource: PayPal.SetupTokenResponse.PaymentSource?
        public var links: [PayPal.VaultLinkDescription]?

        @inline(never)
        public init(
            id: String? = nil,
            customer: PayPal.SetupTokenResponse.Customer? = nil,
            status: PayPal.SetupTokenResponse.Status? = nil,
            paymentSource: PayPal.SetupTokenResponse.PaymentSource? = nil,
            links: [PayPal.VaultLinkDescription]? = nil
        ) {
            self.id = id
            self.customer = customer
            self.status = status
            self.paymentSource = paymentSource
            self.links = links
        }
    }
}

extension PayPal.SetupTokenResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CREATED": .created
            case "PAYER_ACTION_REQUIRED": .payerActionRequired
            case "APPROVED": .approved
            case "VAULTED": .vaulted
            case "TOKENIZED": .tokenized
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .created: "CREATED"
        case .payerActionRequired: "PAYER_ACTION_REQUIRED"
        case .approved: "APPROVED"
        case .vaulted: "VAULTED"
        case .tokenized: "TOKENIZED"
        case .other(let value): value
        }
    }
}

extension PayPal.SetupTokenResponse.PaymentSource.Card.Brand {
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
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension PayPal.SetupTokenResponse.PaymentSource.Card.VerificationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VERIFIED": .verified
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .verified: "VERIFIED"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension PayPal.SetupTokenResponse.PaymentSource.Card.TypeValue {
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

extension PayPal.SetupTokenResponse.PaymentSource.Card {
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
        case unknown
        case other(String)
    }
}

extension PayPal.SetupTokenResponse.PaymentSource.Card {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingAddress: Hashable, Sendable, JSON.Coded {
        public var countryCode: String
        @Named("address_line_1")
        public var addressLine1: String?
        @Named("address_line_2")
        public var addressLine2: String?
        @Named("admin_area_2")
        public var adminArea2: String?
        @Named("admin_area_1")
        public var adminArea1: String?
        public var postalCode: String?
        public var id: String?

        public init(countryCode: String, addressLine1: String? = nil, addressLine2: String? = nil, adminArea2: String? = nil, adminArea1: String? = nil, postalCode: String? = nil, id: String? = nil) {
            self.countryCode = countryCode
            self.addressLine1 = addressLine1
            self.addressLine2 = addressLine2
            self.adminArea2 = adminArea2
            self.adminArea1 = adminArea1
            self.postalCode = postalCode
            self.id = id
        }
    }
}

extension PayPal.SetupTokenResponse.PaymentSource.Card {
    public enum VerificationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case verified
        case failed
        case other(String)
    }
}

extension PayPal.SetupTokenResponse.PaymentSource.Card {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationResult: Hashable, Sendable, JSON.Coded {
        public var threeDSecure: PayPal.VaultThreeDSecureAuthentication?

        public init(threeDSecure: PayPal.VaultThreeDSecureAuthentication? = nil) {
            self.threeDSecure = threeDSecure
        }
    }
}

extension PayPal.SetupTokenResponse.PaymentSource.Card {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case credit
        case debit
        case prepaid
        case store
        case unknown
        case other(String)
    }
}

extension PayPal.SetupTokenResponse.PaymentSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Card: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var lastDigits: String?
        public var brand: PayPal.SetupTokenResponse.PaymentSource.Card.Brand?
        public var expiry: String?
        public var billingAddress: PayPal.SetupTokenResponse.PaymentSource.Card.BillingAddress?
        public var verificationStatus: PayPal.SetupTokenResponse.PaymentSource.Card.VerificationStatus?
        public var verification: PayPal.CardVerificationDetails?
        public var networkTransactionReference: PayPal.NetworkTransactionReferenceResponse?
        public var authenticationResult: PayPal.SetupTokenResponse.PaymentSource.Card.AuthenticationResult?
        public var binDetails: PayPal.VaultBinDetails?
        public var type: PayPal.SetupTokenResponse.PaymentSource.Card.TypeValue?

        public init(
            name: String? = nil,
            lastDigits: String? = nil,
            brand: PayPal.SetupTokenResponse.PaymentSource.Card.Brand? = nil,
            expiry: String? = nil,
            billingAddress: PayPal.SetupTokenResponse.PaymentSource.Card.BillingAddress? = nil,
            verificationStatus: PayPal.SetupTokenResponse.PaymentSource.Card.VerificationStatus? = nil,
            verification: PayPal.CardVerificationDetails? = nil,
            networkTransactionReference: PayPal.NetworkTransactionReferenceResponse? = nil,
            authenticationResult: PayPal.SetupTokenResponse.PaymentSource.Card.AuthenticationResult? = nil,
            binDetails: PayPal.VaultBinDetails? = nil,
            type: PayPal.SetupTokenResponse.PaymentSource.Card.TypeValue? = nil
        ) {
            self.name = name
            self.lastDigits = lastDigits
            self.brand = brand
            self.expiry = expiry
            self.billingAddress = billingAddress
            self.verificationStatus = verificationStatus
            self.verification = verification
            self.networkTransactionReference = networkTransactionReference
            self.authenticationResult = authenticationResult
            self.binDetails = binDetails
            self.type = type
        }
    }
}

extension PayPal.SetupTokenResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Customer: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var merchantCustomerId: String?

        public init(id: String? = nil, merchantCustomerId: String? = nil) {
            self.id = id
            self.merchantCustomerId = merchantCustomerId
        }
    }
}

extension PayPal.SetupTokenResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case payerActionRequired
        case approved
        case vaulted
        case tokenized
        case other(String)
    }
}

extension PayPal.SetupTokenResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentSource: Hashable, Sendable, JSON.Coded {
        public var card: PayPal.SetupTokenResponse.PaymentSource.Card?
        public var paypal: PayPal.VaultPaypalWalletResponse?
        public var venmo: PayPal.VenmoResponse?

        @inline(never)
        public init(card: PayPal.SetupTokenResponse.PaymentSource.Card? = nil, paypal: PayPal.VaultPaypalWalletResponse? = nil, venmo: PayPal.VenmoResponse? = nil) {
            self.card = card
            self.paypal = paypal
            self.venmo = venmo
        }
    }
}
