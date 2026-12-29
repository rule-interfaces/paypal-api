public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultResponse: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var status: PayPal.VaultResponse.Status?
        public var customer: PayPal.VaultResponse.Customer?
        public var links: [PayPal.LinkDescription]?

        public init(id: String? = nil, status: PayPal.VaultResponse.Status? = nil, customer: PayPal.VaultResponse.Customer? = nil, links: [PayPal.LinkDescription]? = nil) {
            self.id = id
            self.status = status
            self.customer = customer
            self.links = links
        }
    }
}

extension PayPal.VaultResponse.Status {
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

extension PayPal.VaultResponse.Customer {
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

extension PayPal.VaultResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case vaulted
        case created
        case approved
        case other(String)
    }
}

extension PayPal.VaultResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Customer: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var emailAddress: String?
        public var phone: PayPal.PhoneWithType?
        public var name: PayPal.VaultResponse.Customer.Name?

        public init(id: String? = nil, emailAddress: String? = nil, phone: PayPal.PhoneWithType? = nil, name: PayPal.VaultResponse.Customer.Name? = nil) {
            self.id = id
            self.emailAddress = emailAddress
            self.phone = phone
            self.name = name
        }
    }
}
