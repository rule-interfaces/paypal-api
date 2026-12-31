public import HTTP
public import HTTP_Router_Reply
public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPal.Path.V1.PaymentExperience {
    public struct WebProfiles: Sendable {
        package let contract: PayPalContracts.API
    }
}

extension PayPal.Path.V1.PaymentExperience {
    public var webProfiles: PayPal.Path.V1.PaymentExperience.WebProfiles { .init(contract: contract) }
}

extension PayPal.Path.V1.PaymentExperience.WebProfiles {
    public func list() async throws(PayPal.Failure) -> [PayPal.WebProfile] { try await self.contract.v1.paymentExperience.webProfiles.list() }

    public func create(
        name: String,
        payPalRequestId: String,
        id: String? = nil,
        temporary: Bool? = nil,
        flowConfig: PayPal.FlowConfig? = nil,
        inputFields: PayPal.InputFields? = nil,
        presentation: PayPal.Presentation? = nil
    ) async throws(PayPal.Failure) -> PayPal.WebProfile {
        try await self.contract.v1.paymentExperience.webProfiles.create(
            PayPalContracts.API.V1.PaymentExperience.WebProfiles.Request.CreateHeaders(payPalRequestId: payPalRequestId),
            PayPalContracts.API.V1.PaymentExperience.WebProfiles.Request.Create(name: name, id: id, temporary: temporary, flowConfig: flowConfig, inputFields: inputFields, presentation: presentation)
        ).body
    }

    public func createReply(
        name: String,
        payPalRequestId: String,
        id: String? = nil,
        temporary: Bool? = nil,
        flowConfig: PayPal.FlowConfig? = nil,
        inputFields: PayPal.InputFields? = nil,
        presentation: PayPal.Presentation? = nil
    ) async throws(PayPal.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, PayPal.WebProfile> {
        try await self.contract.v1.paymentExperience.webProfiles.create(
            PayPalContracts.API.V1.PaymentExperience.WebProfiles.Request.CreateHeaders(payPalRequestId: payPalRequestId),
            PayPalContracts.API.V1.PaymentExperience.WebProfiles.Request.Create(name: name, id: id, temporary: temporary, flowConfig: flowConfig, inputFields: inputFields, presentation: presentation)
        )
    }
}
