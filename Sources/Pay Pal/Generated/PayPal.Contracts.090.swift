public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPal.Path.V2.Invoicing {
    public struct Template: Sendable {
        package let contract: PayPalContracts.API
        package let templateId: String
    }
}

extension PayPal.Path.V2.Invoicing {
    public func template(_ templateId: String) -> PayPal.Path.V2.Invoicing.Template { .init(contract: contract, templateId: templateId) }
}

extension PayPal.Path.V2.Invoicing.Template {
    public func get() async throws(PayPal.Failure) -> PayPal.Template { try await self.contract.v2.invoicing.templates.get(templateId: self.templateId) }

    public func replace(
        id: String? = nil,
        name: String? = nil,
        defaultTemplate: Bool? = nil,
        templateInfo: PayPal.TemplateInfo? = nil,
        settings: PayPal.TemplateSettings? = nil,
        unitOfMeasure: PayPalContracts.API.V2.Invoicing.Templates.Request.Replace.UnitOfMeasure? = nil,
        standardTemplate: Bool? = nil,
        links: [PayPal.VaultLinkDescription]? = nil
    ) async throws(PayPal.Failure) -> PayPal.Template {
        try await self.contract.v2.invoicing.templates.replace(
            templateId: self.templateId,
            PayPalContracts.API.V2.Invoicing.Templates.Request.Replace(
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

    public func delete() async throws(PayPal.Failure) { try await self.contract.v2.invoicing.templates.delete(templateId: self.templateId) }
}
