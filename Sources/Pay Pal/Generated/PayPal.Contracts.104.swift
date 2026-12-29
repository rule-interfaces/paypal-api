public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPal.Path.V1.Billing {
    public struct Plan: Sendable {
        package let contract: PayPalContracts.API
        package let id: String
    }
}

extension PayPal.Path.V1.Billing {
    public func plan(_ id: String) -> PayPal.Path.V1.Billing.Plan { .init(contract: contract, id: id) }
}

extension PayPal.Path.V1.Billing.Plan {
    public func get() async throws(PayPal.Failure) -> PayPal.SubscriptionPlan { try await self.contract.v1.billing.plans.get(id: self.id) }

    public func update(_ request: [PayPal.Patch]) async throws(PayPal.Failure) { try await self.contract.v1.billing.plans.update(id: self.id, request) }

    public func activate() async throws(PayPal.Failure) { try await self.contract.v1.billing.plans.activate(id: self.id) }

    public func deactivate() async throws(PayPal.Failure) { try await self.contract.v1.billing.plans.deactivate(id: self.id) }

    public func updatePricingSchemes(pricingSchemes: [PayPal.UpdatePricingSchemeRequest]) async throws(PayPal.Failure) {
        try await self.contract.v1.billing.plans.updatePricingSchemes(id: self.id, PayPalContracts.API.V1.Billing.Plans.Request.UpdatePricingSchemes(pricingSchemes: pricingSchemes))
    }
}
