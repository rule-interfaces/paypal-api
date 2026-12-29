public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxInfo: Hashable, Sendable, JSON.Coded {
        public var taxId: String
        public var taxIdType: PayPal.TaxInfo.TaxIdType

        public init(taxId: String, taxIdType: PayPal.TaxInfo.TaxIdType) {
            self.taxId = taxId
            self.taxIdType = taxIdType
        }
    }
}

extension PayPal.TaxInfo.TaxIdType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BR_CPF": .brCpf
            case "BR_CNPJ": .brCnpj
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .brCpf: "BR_CPF"
        case .brCnpj: "BR_CNPJ"
        case .other(let value): value
        }
    }
}

extension PayPal.TaxInfo {
    public enum TaxIdType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case brCpf
        case brCnpj
        case other(String)
    }
}
