public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPalContracts.API.V2.Invoicing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Templates: Templates.Interface, Sendable {
        public protocol Interface {
            func list(_ query: PayPalContracts.API.V2.Invoicing.Templates.Request.ListQuery) async throws(PayPal.Failure) -> PayPal.Templates
            func create(_ request: PayPalContracts.API.V2.Invoicing.Templates.Request.Create) async throws(PayPal.Failure) -> PayPal.Template
            func get(templateId: String) async throws(PayPal.Failure) -> PayPal.Template
            func replace(templateId: String, _ request: PayPalContracts.API.V2.Invoicing.Templates.Request.Replace) async throws(PayPal.Failure) -> PayPal.Template
            func delete(templateId: String) async throws(PayPal.Failure)
        }
    }
}

extension PayPalContracts.API.V2.Invoicing.Templates: HTTP.Interface {}

extension PayPalContracts.API.V2.Invoicing.Templates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/invoicing/templates"
        HTTP.Query.form(PayPalContracts.API.V2.Invoicing.Templates.Request.ListQuery.self)
    }
}

extension PayPalContracts.API.V2.Invoicing.Templates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/invoicing/templates"
        HTTP.Body.json(PayPalContracts.API.V2.Invoicing.Templates.Request.Create.self)
    }
}

extension PayPalContracts.API.V2.Invoicing.Templates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/invoicing/templates"
        \.templateId
    }
}

extension PayPalContracts.API.V2.Invoicing.Templates.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/invoicing/templates"
        \.templateId
        HTTP.Body.json(PayPalContracts.API.V2.Invoicing.Templates.Request.Replace.self)
    }
}

extension PayPalContracts.API.V2.Invoicing.Templates.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/invoicing/templates"
        \.templateId
    }
}

extension PayPalContracts.API.V2.Invoicing.Templates {
    public enum Request {}
}

extension PayPalContracts.API.V2.Invoicing.Templates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var page: Int64?
        public var pageSize: Int64?

        public init(fields: String? = nil, page: Int64? = nil, pageSize: Int64? = nil) {
            self.fields = fields
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension PayPalContracts.API.V2.Invoicing.Templates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var defaultTemplate: Bool?
        public var templateInfo: PayPal.TemplateInfo?
        public var settings: PayPal.TemplateSettings?
        public var unitOfMeasure: PayPalContracts.API.V2.Invoicing.Templates.Request.Create.UnitOfMeasure?
        public var standardTemplate: Bool?
        public var links: [PayPal.VaultLinkDescription]?

        @inline(never)
        public init(
            id: String? = nil,
            name: String? = nil,
            defaultTemplate: Bool? = nil,
            templateInfo: PayPal.TemplateInfo? = nil,
            settings: PayPal.TemplateSettings? = nil,
            unitOfMeasure: PayPalContracts.API.V2.Invoicing.Templates.Request.Create.UnitOfMeasure? = nil,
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

extension PayPalContracts.API.V2.Invoicing.Templates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var defaultTemplate: Bool?
        public var templateInfo: PayPal.TemplateInfo?
        public var settings: PayPal.TemplateSettings?
        public var unitOfMeasure: PayPalContracts.API.V2.Invoicing.Templates.Request.Replace.UnitOfMeasure?
        public var standardTemplate: Bool?
        public var links: [PayPal.VaultLinkDescription]?

        @inline(never)
        public init(
            id: String? = nil,
            name: String? = nil,
            defaultTemplate: Bool? = nil,
            templateInfo: PayPal.TemplateInfo? = nil,
            settings: PayPal.TemplateSettings? = nil,
            unitOfMeasure: PayPalContracts.API.V2.Invoicing.Templates.Request.Replace.UnitOfMeasure? = nil,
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

extension PayPalContracts.API.V2.Invoicing.Templates.Request.Create.UnitOfMeasure {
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

extension PayPalContracts.API.V2.Invoicing.Templates.Request.Create {
    public enum UnitOfMeasure: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case quantity
        case hours
        case amount
        case other(String)
    }
}

extension PayPalContracts.API.V2.Invoicing.Templates.Request.Replace.UnitOfMeasure {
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

extension PayPalContracts.API.V2.Invoicing.Templates.Request.Replace {
    public enum UnitOfMeasure: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case quantity
        case hours
        case amount
        case other(String)
    }
}
