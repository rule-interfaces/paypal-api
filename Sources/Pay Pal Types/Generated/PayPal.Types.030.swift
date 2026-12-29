public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Template: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var defaultTemplate: Bool?
        public var templateInfo: PayPal.TemplateInfo?
        public var settings: PayPal.TemplateSettings?
        public var unitOfMeasure: PayPal.Template.UnitOfMeasure?
        public var standardTemplate: Bool?
        public var links: [PayPal.VaultLinkDescription]?

        @inline(never)
        public init(
            id: String? = nil,
            name: String? = nil,
            defaultTemplate: Bool? = nil,
            templateInfo: PayPal.TemplateInfo? = nil,
            settings: PayPal.TemplateSettings? = nil,
            unitOfMeasure: PayPal.Template.UnitOfMeasure? = nil,
            standardTemplate: Bool? = nil,
            links: [PayPal.VaultLinkDescription]? = nil
        ) {
            self.id = id
            self.name = name
            self.defaultTemplate = defaultTemplate
            self.templateInfo = templateInfo
            self.settings = settings
            self.unitOfMeasure = unitOfMeasure
            self.standardTemplate = standardTemplate
            self.links = links
        }
    }
}

extension PayPal.Template.UnitOfMeasure {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "QUANTITY": .quantity
            case "HOURS": .hours
            case "AMOUNT": .amount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .quantity: "QUANTITY"
        case .hours: "HOURS"
        case .amount: "AMOUNT"
        case .other(let value): value
        }
    }
}

extension PayPal.Template {
    public enum UnitOfMeasure: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case quantity
        case hours
        case amount
        case other(String)
    }
}
