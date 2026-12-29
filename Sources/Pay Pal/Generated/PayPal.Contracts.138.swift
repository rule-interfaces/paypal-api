public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPal.Path.V1.PaymentExperience {
    public struct WebProfile: Sendable {
        package let contract: PayPalContracts.API
        package let id: String
    }
}

extension PayPal.Path.V1.PaymentExperience {
    public func webProfile(_ id: String) -> PayPal.Path.V1.PaymentExperience.WebProfile { .init(contract: contract, id: id) }
}

extension PayPal.Path.V1.PaymentExperience.WebProfile {
    public func get() async throws(PayPal.Failure) -> PayPal.WebProfile { try await self.contract.v1.paymentExperience.webProfiles.get(id: self.id) }

    public func replace(
        name: String,
        id: String? = nil,
        temporary: Bool? = nil,
        flowConfig: PayPal.FlowConfig? = nil,
        inputFields: PayPal.InputFields? = nil,
        presentation: PayPal.Presentation? = nil
    ) async throws(PayPal.Failure) {
        try await self.contract.v1.paymentExperience.webProfiles.replace(
            id: self.id,
            PayPalContracts.API.V1.PaymentExperience.WebProfiles.Request.Replace(name: name, id: id, temporary: temporary, flowConfig: flowConfig, inputFields: inputFields, presentation: presentation)
        )
    }

    public func update(_ request: [PayPal.Patch]) async throws(PayPal.Failure) { try await self.contract.v1.paymentExperience.webProfiles.update(id: self.id, request) }

    public func delete() async throws(PayPal.Failure) { try await self.contract.v1.paymentExperience.webProfiles.delete(id: self.id) }
}
