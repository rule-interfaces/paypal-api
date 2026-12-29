public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Pay_Pal_Types

extension PayPalContracts.API.V1.Payments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PayoutsItem: PayoutsItem.Interface, Sendable {
        public protocol Interface {
            func get(payoutItemId: String) async throws(PayPal.Failure) -> PayPal.PayoutItem
            func cancel(payoutItemId: String) async throws(PayPal.Failure) -> PayPal.PayoutItem
        }
    }
}

extension PayPalContracts.API.V1.Payments.PayoutsItem: HTTP.Interface {}

extension PayPalContracts.API.V1.Payments.PayoutsItem.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/payments/payouts-item"
        \.payoutItemId
    }
}

extension PayPalContracts.API.V1.Payments.PayoutsItem.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/payments/payouts-item"
        \.payoutItemId
        "cancel"
    }
}
