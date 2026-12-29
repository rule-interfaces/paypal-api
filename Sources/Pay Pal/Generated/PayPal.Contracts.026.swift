public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPalContracts.API.V3.Vault {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SetupTokens: SetupTokens.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: PayPalContracts.API.V3.Vault.SetupTokens.Request.CreateHeaders,
                _ request: PayPalContracts.API.V3.Vault.SetupTokens.Request.Create
            ) async throws(PayPal.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, PayPal.SetupTokenResponse>
            func get(id: String) async throws(PayPal.Failure) -> PayPal.SetupTokenResponse
        }
    }
}

extension PayPalContracts.API.V3.Vault.SetupTokens: HTTP.Interface {}

extension PayPalContracts.API.V3.Vault.SetupTokens.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/vault/setup-tokens"
        HTTP.Header.record(PayPalContracts.API.V3.Vault.SetupTokens.Request.CreateHeaders.self)
        HTTP.Body.json(PayPalContracts.API.V3.Vault.SetupTokens.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<PayPal.SetupTokenResponse.Codec>>, PayPal.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(PayPal.SetupTokenResponse.coder)), or: PayPal.Failure.refusal)
    }
}

extension PayPalContracts.API.V3.Vault.SetupTokens.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/vault/setup-tokens"
        \.id
    }
}

extension PayPalContracts.API.V3.Vault.SetupTokens {
    public enum Request {}
}

extension PayPalContracts.API.V3.Vault.SetupTokens.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var payPalRequestId: String?

        public init(payPalRequestId: String? = nil) {
            self.payPalRequestId = payPalRequestId
        }
    }
}

extension PayPalContracts.API.V3.Vault.SetupTokens.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var paymentSource: PayPalContracts.API.V3.Vault.SetupTokens.Request.Create.PaymentSource
        public var customer: PayPalContracts.API.V3.Vault.SetupTokens.Request.Create.Customer?

        @inline(never)
        public init(paymentSource: PayPalContracts.API.V3.Vault.SetupTokens.Request.Create.PaymentSource, customer: PayPalContracts.API.V3.Vault.SetupTokens.Request.Create.Customer? = nil) {
            self.paymentSource = paymentSource
            self.customer = customer
        }
    }
}

extension PayPalContracts.API.V3.Vault.SetupTokens.Request.CreateHeaders {
    public static var names: [String] { ["PayPal-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(payPalRequestId: values.payPalRequestId)
    }

    public var values: Values { .init(payPalRequestId: payPalRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension PayPalContracts.API.V3.Vault.SetupTokens.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("PayPal-Request-Id")
        public var payPalRequestId: String?

        public init(payPalRequestId: String? = nil) {
            self.payPalRequestId = payPalRequestId
        }
    }
}

extension PayPalContracts.API.V3.Vault.SetupTokens.Request.Create.PaymentSource.Card.Brand {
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

extension PayPalContracts.API.V3.Vault.SetupTokens.Request.Create.PaymentSource.Card.VerificationMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SCA_WHEN_REQUIRED": .scaWhenRequired
            case "SCA_ALWAYS": .scaAlways
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .scaWhenRequired: "SCA_WHEN_REQUIRED"
        case .scaAlways: "SCA_ALWAYS"
        case .other(let value): value
        }
    }
}

extension PayPalContracts.API.V3.Vault.SetupTokens.Request.Create.PaymentSource.Card.ExperienceContext.VaultInstruction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ON_CREATE_PAYMENT_TOKENS": .onCreatePaymentTokens
            case "ON_PAYER_APPROVAL": .onPayerApproval
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .onCreatePaymentTokens: "ON_CREATE_PAYMENT_TOKENS"
        case .onPayerApproval: "ON_PAYER_APPROVAL"
        case .other(let value): value
        }
    }
}

extension PayPalContracts.API.V3.Vault.SetupTokens.Request.Create.PaymentSource.Card.ExperienceContext {
    public enum VaultInstruction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case onCreatePaymentTokens
        case onPayerApproval
        case other(String)
    }
}

extension PayPalContracts.API.V3.Vault.SetupTokens.Request.Create.PaymentSource.Card {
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

extension PayPalContracts.API.V3.Vault.SetupTokens.Request.Create.PaymentSource.Card {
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

        public init(countryCode: String, addressLine1: String? = nil, addressLine2: String? = nil, adminArea2: String? = nil, adminArea1: String? = nil, postalCode: String? = nil) {
            self.countryCode = countryCode
            self.addressLine1 = addressLine1
            self.addressLine2 = addressLine2
            self.adminArea2 = adminArea2
            self.adminArea1 = adminArea1
            self.postalCode = postalCode
        }
    }
}

extension PayPalContracts.API.V3.Vault.SetupTokens.Request.Create.PaymentSource.Card {
    public enum VerificationMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scaWhenRequired
        case scaAlways
        case other(String)
    }
}

extension PayPalContracts.API.V3.Vault.SetupTokens.Request.Create.PaymentSource.Card {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperienceContext: Hashable, Sendable, JSON.Coded {
        public var brandName: String?
        public var locale: String?
        public var returnUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var cancelUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var vaultInstruction: PayPalContracts.API.V3.Vault.SetupTokens.Request.Create.PaymentSource.Card.ExperienceContext.VaultInstruction?

        public init(
            brandName: String? = nil,
            locale: String? = nil,
            returnUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            cancelUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            vaultInstruction: PayPalContracts.API.V3.Vault.SetupTokens.Request.Create.PaymentSource.Card.ExperienceContext.VaultInstruction? = nil
        ) {
            self.brandName = brandName
            self.locale = locale
            self.returnUrl = returnUrl
            self.cancelUrl = cancelUrl
            self.vaultInstruction = vaultInstruction
        }
    }
}

extension PayPalContracts.API.V3.Vault.SetupTokens.Request.Create.PaymentSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Card: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var number: String?
        public var expiry: String?
        public var securityCode: String?
        public var brand: PayPalContracts.API.V3.Vault.SetupTokens.Request.Create.PaymentSource.Card.Brand?
        public var billingAddress: PayPalContracts.API.V3.Vault.SetupTokens.Request.Create.PaymentSource.Card.BillingAddress?
        public var verificationMethod: PayPalContracts.API.V3.Vault.SetupTokens.Request.Create.PaymentSource.Card.VerificationMethod?
        public var experienceContext: PayPalContracts.API.V3.Vault.SetupTokens.Request.Create.PaymentSource.Card.ExperienceContext?
        public var networkTransactionReference: JSON?

        public init(
            name: String? = nil,
            number: String? = nil,
            expiry: String? = nil,
            securityCode: String? = nil,
            brand: PayPalContracts.API.V3.Vault.SetupTokens.Request.Create.PaymentSource.Card.Brand? = nil,
            billingAddress: PayPalContracts.API.V3.Vault.SetupTokens.Request.Create.PaymentSource.Card.BillingAddress? = nil,
            verificationMethod: PayPalContracts.API.V3.Vault.SetupTokens.Request.Create.PaymentSource.Card.VerificationMethod? = nil,
            experienceContext: PayPalContracts.API.V3.Vault.SetupTokens.Request.Create.PaymentSource.Card.ExperienceContext? = nil,
            networkTransactionReference: JSON? = nil
        ) {
            self.name = name
            self.number = number
            self.expiry = expiry
            self.securityCode = securityCode
            self.brand = brand
            self.billingAddress = billingAddress
            self.verificationMethod = verificationMethod
            self.experienceContext = experienceContext
            self.networkTransactionReference = networkTransactionReference
        }
    }
}

extension PayPalContracts.API.V3.Vault.SetupTokens.Request.Create {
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

extension PayPalContracts.API.V3.Vault.SetupTokens.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentSource: Hashable, Sendable, JSON.Coded {
        public var card: PayPalContracts.API.V3.Vault.SetupTokens.Request.Create.PaymentSource.Card?
        public var paypal: PayPal.PaypalWalletRequest?
        public var venmo: PayPal.VenmoRequest?
        public var token: PayPal.TokenIdRequest?

        @inline(never)
        public init(
            card: PayPalContracts.API.V3.Vault.SetupTokens.Request.Create.PaymentSource.Card? = nil,
            paypal: PayPal.PaypalWalletRequest? = nil,
            venmo: PayPal.VenmoRequest? = nil,
            token: PayPal.TokenIdRequest? = nil
        ) {
            self.card = card
            self.paypal = paypal
            self.venmo = venmo
            self.token = token
        }
    }
}
