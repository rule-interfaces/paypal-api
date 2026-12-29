public import Coder
public import IETF_RFC_3986
public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPal.Path.V1.Shipping {
    public struct Tracker: Sendable {
        package let contract: PayPalContracts.API
        package let id: String
    }
}

extension PayPal.Path.V1.Shipping {
    public func tracker(_ id: String) -> PayPal.Path.V1.Shipping.Tracker { .init(contract: contract, id: id) }
}

extension PayPal.Path.V1.Shipping.Tracker {
    public func get(accountId: String? = nil) async throws(PayPal.Failure) -> PayPal.TrackingTracker {
        try await self.contract.v1.shipping.trackers.get(id: self.id, PayPalContracts.API.V1.Shipping.Trackers.Request.GetQuery(accountId: accountId))
    }

    public func replace(
        transactionId: String,
        status: PayPalContracts.API.V1.Shipping.Trackers.Request.Replace.Status,
        trackingNumber: String? = nil,
        trackingNumberType: PayPalContracts.API.V1.Shipping.Trackers.Request.Replace.TrackingNumberType? = nil,
        shipmentDate: String? = nil,
        carrier: PayPalContracts.API.V1.Shipping.Trackers.Request.Replace.Carrier? = nil,
        carrierNameOther: String? = nil,
        postagePaymentId: String? = nil,
        notifyBuyer: Bool? = nil,
        quantity: Int64? = nil,
        trackingNumberValidated: Bool? = nil,
        lastUpdatedTime: String? = nil,
        shipmentDirection: PayPalContracts.API.V1.Shipping.Trackers.Request.Replace.ShipmentDirection? = nil,
        shipmentUploader: PayPalContracts.API.V1.Shipping.Trackers.Request.Replace.ShipmentUploader? = nil,
        accountId: String? = nil,
        trackingUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        links: [PayPal.VaultLinkDescription]? = nil
    ) async throws(PayPal.Failure) {
        try await self.contract.v1.shipping.trackers.replace(
            id: self.id,
            PayPalContracts.API.V1.Shipping.Trackers.Request.Replace(
                transactionId: transactionId,
                status: status,
                trackingNumber: trackingNumber,
                trackingNumberType: trackingNumberType,
                shipmentDate: shipmentDate,
                carrier: carrier,
                carrierNameOther: carrierNameOther,
                postagePaymentId: postagePaymentId,
                notifyBuyer: notifyBuyer,
                quantity: quantity,
                trackingNumberValidated: trackingNumberValidated,
                lastUpdatedTime: lastUpdatedTime,
                shipmentDirection: shipmentDirection,
                shipmentUploader: shipmentUploader,
                accountId: accountId,
                trackingUrl: trackingUrl,
                links: links
            )
        )
    }
}
