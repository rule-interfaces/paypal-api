public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BusinessDocument: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var labels: [String]?
        public var name: String?
        public var identificationNumber: String?
        public var issueDate: String?
        public var expiryDate: String?
        public var issuingCountryCode: String?
        public var files: [PayPal.FileReference]?
        public var links: [PayPal.VaultLinkDescription]?
        public var type: PayPal.BusinessDocument.TypeValue?

        public init(
            id: String? = nil,
            labels: [String]? = nil,
            name: String? = nil,
            identificationNumber: String? = nil,
            issueDate: String? = nil,
            expiryDate: String? = nil,
            issuingCountryCode: String? = nil,
            files: [PayPal.FileReference]? = nil,
            links: [PayPal.VaultLinkDescription]? = nil,
            type: PayPal.BusinessDocument.TypeValue? = nil
        ) {
            self.id = id
            self.labels = labels
            self.name = name
            self.identificationNumber = identificationNumber
            self.issueDate = issueDate
            self.expiryDate = expiryDate
            self.issuingCountryCode = issuingCountryCode
            self.files = files
            self.links = links
            self.type = type
        }
    }
}

extension PayPal.BusinessDocument.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SOCIAL_SECURITY_NUMBER": .socialSecurityNumber
            case "EMPLOYMENT_IDENTIFICATION_NUMBER": .employmentIdentificationNumber
            case "TAX_IDENTIFICATION_NUMBER": .taxIdentificationNumber
            case "PASSPORT_NUMBER": .passportNumber
            case "PENSION_FUND_ID": .pensionFundId
            case "MEDICAL_INSURANCE_ID": .medicalInsuranceId
            case "CNPJ": .cnpj
            case "CPF": .cpf
            case "PAN": .pan
            case "BUSINESS_REGISTRATION": .businessRegistration
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .socialSecurityNumber: "SOCIAL_SECURITY_NUMBER"
        case .employmentIdentificationNumber: "EMPLOYMENT_IDENTIFICATION_NUMBER"
        case .taxIdentificationNumber: "TAX_IDENTIFICATION_NUMBER"
        case .passportNumber: "PASSPORT_NUMBER"
        case .pensionFundId: "PENSION_FUND_ID"
        case .medicalInsuranceId: "MEDICAL_INSURANCE_ID"
        case .cnpj: "CNPJ"
        case .cpf: "CPF"
        case .pan: "PAN"
        case .businessRegistration: "BUSINESS_REGISTRATION"
        case .other(let value): value
        }
    }
}

extension PayPal.BusinessDocument {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case socialSecurityNumber
        case employmentIdentificationNumber
        case taxIdentificationNumber
        case passportNumber
        case pensionFundId
        case medicalInsuranceId
        case cnpj
        case cpf
        case pan
        case businessRegistration
        case other(String)
    }
}
