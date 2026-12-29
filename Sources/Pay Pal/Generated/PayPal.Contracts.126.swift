public import Coder
public import IETF_RFC_3986
public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPal.Path.V1.Notifications {
    public struct Webhooks: Sendable {
        package let contract: PayPalContracts.API
    }
}

extension PayPal.Path.V1.Notifications {
    public var webhooks: PayPal.Path.V1.Notifications.Webhooks { .init(contract: contract) }
}

extension PayPal.Path.V1.Notifications.Webhooks {
    public func list(anchorType: PayPalContracts.API.V1.Notifications.Webhooks.Request.ListQuery.AnchorType? = nil) async throws(PayPal.Failure) -> PayPal.WebhookList {
        try await self.contract.v1.notifications.webhooks.list(PayPalContracts.API.V1.Notifications.Webhooks.Request.ListQuery(anchorType: anchorType))
    }

    public func create(
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        eventTypes: [PayPal.EventType],
        id: String? = nil,
        links: [PayPal.VaultLinkDescription]? = nil
    ) async throws(PayPal.Failure) -> PayPal.Webhook {
        try await self.contract.v1.notifications.webhooks.create(PayPalContracts.API.V1.Notifications.Webhooks.Request.Create(url: url, eventTypes: eventTypes, id: id, links: links))
    }
}
