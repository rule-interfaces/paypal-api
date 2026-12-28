public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BusinessTypeInfo: Hashable, Sendable, JSON.Coded {
        public var type: PayPal.BusinessTypeInfo.TypeValue?
        public var subtype: PayPal.BusinessTypeInfo.Subtype?

        public init(type: PayPal.BusinessTypeInfo.TypeValue? = nil, subtype: PayPal.BusinessTypeInfo.Subtype? = nil) {
            self.type = type
            self.subtype = subtype
        }
    }
}

extension PayPal.BusinessTypeInfo.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ANY_OTHER_BUSINESS_ENTITY": .anyOtherBusinessEntity
            case "ASSOCIATION": .association
            case "CORPORATION": .corporation
            case "GENERAL_PARTNERSHIP": .generalPartnership
            case "GOVERNMENT": .government
            case "INDIVIDUAL": .individual
            case "LIMITED_LIABILITY_PARTNERSHIP": .limitedLiabilityPartnership
            case "LIMITED_LIABILITY_PROPRIETORS": .limitedLiabilityProprietors
            case "LIMITED_LIABILITY_PRIVATE_CORPORATION": .limitedLiabilityPrivateCorporation
            case "LIMITED_PARTNERSHIP": .limitedPartnership
            case "LIMITED_PARTNERSHIP_PRIVATE_CORPORATION": .limitedPartnershipPrivateCorporation
            case "NONPROFIT": .nonprofit
            case "ONLY_BUY_OR_SEND_MONEY": .onlyBuyOrSendMoney
            case "OTHER_CORPORATE_BODY": .otherCorporateBody
            case "PARTNERSHIP": .partnership
            case "PRIVATE_PARTNERSHIP": .privatePartnership
            case "PROPRIETORSHIP": .proprietorship
            case "PROPRIETORSHIP_CRAFTSMAN": .proprietorshipCraftsman
            case "PROPRIETORY_COMPANY": .proprietoryCompany
            case "PRIVATE_CORPORATION": .privateCorporation
            case "PUBLIC_COMPANY": .publicCompany
            case "PUBLIC_CORPORATION": .publicCorporation
            case "PUBLIC_PARTNERSHIP": .publicPartnership
            case "REGISTERED_COOPERATIVE": .registeredCooperative
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .anyOtherBusinessEntity: "ANY_OTHER_BUSINESS_ENTITY"
        case .association: "ASSOCIATION"
        case .corporation: "CORPORATION"
        case .generalPartnership: "GENERAL_PARTNERSHIP"
        case .government: "GOVERNMENT"
        case .individual: "INDIVIDUAL"
        case .limitedLiabilityPartnership: "LIMITED_LIABILITY_PARTNERSHIP"
        case .limitedLiabilityProprietors: "LIMITED_LIABILITY_PROPRIETORS"
        case .limitedLiabilityPrivateCorporation: "LIMITED_LIABILITY_PRIVATE_CORPORATION"
        case .limitedPartnership: "LIMITED_PARTNERSHIP"
        case .limitedPartnershipPrivateCorporation: "LIMITED_PARTNERSHIP_PRIVATE_CORPORATION"
        case .nonprofit: "NONPROFIT"
        case .onlyBuyOrSendMoney: "ONLY_BUY_OR_SEND_MONEY"
        case .otherCorporateBody: "OTHER_CORPORATE_BODY"
        case .partnership: "PARTNERSHIP"
        case .privatePartnership: "PRIVATE_PARTNERSHIP"
        case .proprietorship: "PROPRIETORSHIP"
        case .proprietorshipCraftsman: "PROPRIETORSHIP_CRAFTSMAN"
        case .proprietoryCompany: "PROPRIETORY_COMPANY"
        case .privateCorporation: "PRIVATE_CORPORATION"
        case .publicCompany: "PUBLIC_COMPANY"
        case .publicCorporation: "PUBLIC_CORPORATION"
        case .publicPartnership: "PUBLIC_PARTNERSHIP"
        case .registeredCooperative: "REGISTERED_COOPERATIVE"
        case .other(let value): value
        }
    }
}

extension PayPal.BusinessTypeInfo.Subtype {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ASSO_TYPE_INCORPORATED": .assoTypeIncorporated
            case "ASSO_TYPE_NON_INCORPORATED": .assoTypeNonIncorporated
            case "GOVT_TYPE_ENTITY": .govtTypeEntity
            case "GOVT_TYPE_EMANATION": .govtTypeEmanation
            case "GOVT_TYPE_ESTD_COMM": .govtTypeEstdComm
            case "GOVT_TYPE_ESTD_FC": .govtTypeEstdFc
            case "GOVT_TYPE_ESTD_ST_TR": .govtTypeEstdStTr
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .assoTypeIncorporated: "ASSO_TYPE_INCORPORATED"
        case .assoTypeNonIncorporated: "ASSO_TYPE_NON_INCORPORATED"
        case .govtTypeEntity: "GOVT_TYPE_ENTITY"
        case .govtTypeEmanation: "GOVT_TYPE_EMANATION"
        case .govtTypeEstdComm: "GOVT_TYPE_ESTD_COMM"
        case .govtTypeEstdFc: "GOVT_TYPE_ESTD_FC"
        case .govtTypeEstdStTr: "GOVT_TYPE_ESTD_ST_TR"
        case .other(let value): value
        }
    }
}

extension PayPal.BusinessTypeInfo {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case anyOtherBusinessEntity
        case association
        case corporation
        case generalPartnership
        case government
        case individual
        case limitedLiabilityPartnership
        case limitedLiabilityProprietors
        case limitedLiabilityPrivateCorporation
        case limitedPartnership
        case limitedPartnershipPrivateCorporation
        case nonprofit
        case onlyBuyOrSendMoney
        case otherCorporateBody
        case partnership
        case privatePartnership
        case proprietorship
        case proprietorshipCraftsman
        case proprietoryCompany
        case privateCorporation
        case publicCompany
        case publicCorporation
        case publicPartnership
        case registeredCooperative
        case other(String)
    }
}

extension PayPal.BusinessTypeInfo {
    public enum Subtype: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case assoTypeIncorporated
        case assoTypeNonIncorporated
        case govtTypeEntity
        case govtTypeEmanation
        case govtTypeEstdComm
        case govtTypeEstdFc
        case govtTypeEstdStTr
        case other(String)
    }
}
