public import HTTP
public import HTTP_Router_Reply
public import Pay_Pal_Types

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
        _ headers: PayPalContracts.API.V1.PaymentExperience.WebProfiles.Request.CreateHeaders,
        _ request: PayPalContracts.API.V1.PaymentExperience.WebProfiles.Request.Create
    ) async throws(PayPal.Failure) -> PayPal.WebProfile {
        try await self.contract.v1.paymentExperience.webProfiles.create(headers, request).body
    }

    public func createReply(
        _ headers: PayPalContracts.API.V1.PaymentExperience.WebProfiles.Request.CreateHeaders,
        _ request: PayPalContracts.API.V1.PaymentExperience.WebProfiles.Request.Create
    ) async throws(PayPal.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, PayPal.WebProfile> {
        try await self.contract.v1.paymentExperience.webProfiles.create(headers, request)
    }
}
