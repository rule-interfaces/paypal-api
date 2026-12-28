public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionVaultResponse: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var status: PayPal.SubscriptionVaultResponse.Status?
        public var customer: PayPal.SubscriptionVaultResponse.Customer?
        public var links: [PayPal.VaultLinkDescription]?

        public init(
            id: String? = nil,
            status: PayPal.SubscriptionVaultResponse.Status? = nil,
            customer: PayPal.SubscriptionVaultResponse.Customer? = nil,
            links: [PayPal.VaultLinkDescription]? = nil
        ) {
            self.id = id
            self.status = status
            self.customer = customer
            self.links = links
        }
    }
}

extension PayPal.SubscriptionVaultResponse.Status {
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

extension PayPal.SubscriptionVaultResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case vaulted
        case created
        case approved
        case other(String)
    }
}

extension PayPal.SubscriptionVaultResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Customer: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}
