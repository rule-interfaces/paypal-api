import Coder_Macros
public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bank: Hashable, Sendable, JSON.Coded {
        public var accountNumber: String
        public var accountType: PayPal.Bank.AccountType
        public var nickName: String?
        public var currencyCode: String?
        public var identifiers: [PayPal.Identifier]?
        public var branchLocation: PayPal.Bank.BranchLocation?
        public var mandate: PayPal.Mandate?

        public init(
            accountNumber: String,
            accountType: PayPal.Bank.AccountType,
            nickName: String? = nil,
            currencyCode: String? = nil,
            identifiers: [PayPal.Identifier]? = nil,
            branchLocation: PayPal.Bank.BranchLocation? = nil,
            mandate: PayPal.Mandate? = nil
        ) {
            self.accountNumber = accountNumber
            self.accountType = accountType
            self.nickName = nickName
            self.currencyCode = currencyCode
            self.identifiers = identifiers
            self.branchLocation = branchLocation
            self.mandate = mandate
        }
    }
}

extension PayPal.Bank.AccountType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CHECKING": .checking
            case "SAVINGS": .savings
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .checking: "CHECKING"
        case .savings: "SAVINGS"
        case .other(let value): value
        }
    }
}

extension PayPal.Bank {
    public enum AccountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case checking
        case savings
        case other(String)
    }
}

extension PayPal.Bank {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BranchLocation: Hashable, Sendable, JSON.Coded {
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
