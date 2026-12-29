public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPal.Path.V2.Invoicing {
    public struct Templates: Sendable {
        package let contract: PayPalContracts.API
    }
}

extension PayPal.Path.V2.Invoicing {
    public var templates: PayPal.Path.V2.Invoicing.Templates { .init(contract: contract) }
}

extension PayPal.Path.V2.Invoicing.Templates {
    public func list(fields: String? = nil, page: Int64? = nil, pageSize: Int64? = nil) async throws(PayPal.Failure) -> PayPal.Templates {
        try await self.contract.v2.invoicing.templates.list(PayPalContracts.API.V2.Invoicing.Templates.Request.ListQuery(fields: fields, page: page, pageSize: pageSize))
    }

    public func create(
        id: String? = nil,
        name: String? = nil,
        defaultTemplate: Bool? = nil,
        templateInfo: PayPal.TemplateInfo? = nil,
        settings: PayPal.TemplateSettings? = nil,
        unitOfMeasure: PayPalContracts.API.V2.Invoicing.Templates.Request.Create.UnitOfMeasure? = nil,
        standardTemplate: Bool? = nil,
        links: [PayPal.VaultLinkDescription]? = nil
    ) async throws(PayPal.Failure) -> PayPal.Template {
        try await self.contract.v2.invoicing.templates.create(
            PayPalContracts.API.V2.Invoicing.Templates.Request.Create(
                id: id,
                name: name,
                defaultTemplate: defaultTemplate,
                templateInfo: templateInfo,
                settings: settings,
                unitOfMeasure: unitOfMeasure,
                standardTemplate: standardTemplate,
                links: links
            )
        )
    }
}
