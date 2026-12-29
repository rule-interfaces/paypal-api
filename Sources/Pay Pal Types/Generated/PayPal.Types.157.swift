public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaypalWalletVaultResponse: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var status: PayPal.PaypalWalletVaultResponse.Status?
        public var customer: PayPal.PaypalWalletCustomer?
        public var links: [PayPal.LinkDescription]?

        public init(id: String? = nil, status: PayPal.PaypalWalletVaultResponse.Status? = nil, customer: PayPal.PaypalWalletCustomer? = nil, links: [PayPal.LinkDescription]? = nil) {
            self.id = id
            self.status = status
            self.customer = customer
            self.links = links
        }
    }
}

extension PayPal.PaypalWalletVaultResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VAULTED": .vaulted
            case "CREATED": .created
            case "APPROVED": .approved
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .vaulted: "VAULTED"
        case .created: "CREATED"
        case .approved: "APPROVED"
        case .other(let value): value
        }
    }
}

extension PayPal.PaypalWalletVaultResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case vaulted
        case created
        case approved
        case other(String)
    }
}
