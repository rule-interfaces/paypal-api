# paypal-api

An unofficial interface for the PayPal API. Not affiliated with or endorsed by PayPal.

The PayPal REST API in Swift, generated from PayPal's OpenAPI descriptions.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/paypal-api", branch: "main")`
- `.product(name: "Pay Pal", package: "paypal-api")`
- `.product(name: "Pay Pal HTTP Client", package: "paypal-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Pay Pal Test Support", package: "paypal-api")`

## Products

- `Pay Pal` (library)
- `Pay Pal HTTP Client` (library)
- `Pay Pal Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Operations

### `PayPalContracts.API.V1.Billing.Plans`

- `list(_:_:)`: `GET /v1/billing/plans`
- `create(_:_:)`: `POST /v1/billing/plans`
- `get(id:)`: `GET /v1/billing/plans/{id}`
- `update(id:_:)`: `PATCH /v1/billing/plans/{id}`
- `activate(id:)`: `POST /v1/billing/plans/{id}/activate`
- `deactivate(id:)`: `POST /v1/billing/plans/{id}/deactivate`
- `updatePricingSchemes(id:_:)`: `POST /v1/billing/plans/{id}/update-pricing-schemes`

### `PayPalContracts.API.V1.Billing.Subscriptions`

- `create(_:_:)`: `POST /v1/billing/subscriptions`
- `get(id:_:)`: `GET /v1/billing/subscriptions/{id}`
- `update(id:_:)`: `PATCH /v1/billing/subscriptions/{id}`
- `revise(id:_:)`: `POST /v1/billing/subscriptions/{id}/revise`
- `suspend(id:_:)`: `POST /v1/billing/subscriptions/{id}/suspend`
- `cancel(id:_:)`: `POST /v1/billing/subscriptions/{id}/cancel`
- `activate(id:_:)`: `POST /v1/billing/subscriptions/{id}/activate`
- `capture(id:_:_:)`: `POST /v1/billing/subscriptions/{id}/capture`

### `PayPalContracts.API.V1.Billing.Subscriptions.Transactions`

- `list(id:_:)`: `GET /v1/billing/subscriptions/{id}/transactions`

### `PayPalContracts.API.V1.Catalogs.Products`

- `list(_:)`: `GET /v1/catalogs/products`
- `create(_:_:)`: `POST /v1/catalogs/products`
- `get(productId:)`: `GET /v1/catalogs/products/{productId}`
- `update(productId:_:)`: `PATCH /v1/catalogs/products/{productId}`

### `PayPalContracts.API.V1.Customer.Disputes`

- `list(_:)`: `GET /v1/customer/disputes`
- `get(id:)`: `GET /v1/customer/disputes/{id}`
- `update(id:_:)`: `PATCH /v1/customer/disputes/{id}`
- `provideEvidence(id:_:)`: `POST /v1/customer/disputes/{id}/provide-evidence`
- `appeal(id:_:)`: `POST /v1/customer/disputes/{id}/appeal`
- `acceptClaim(id:_:)`: `POST /v1/customer/disputes/{id}/accept-claim`
- `adjudicate(id:_:)`: `POST /v1/customer/disputes/{id}/adjudicate`
- `requireEvidence(id:_:)`: `POST /v1/customer/disputes/{id}/require-evidence`
- `escalate(id:_:)`: `POST /v1/customer/disputes/{id}/escalate`
- `sendMessage(id:_:)`: `POST /v1/customer/disputes/{id}/send-message`
- `makeOffer(id:_:)`: `POST /v1/customer/disputes/{id}/make-offer`
- `acceptOffer(id:_:)`: `POST /v1/customer/disputes/{id}/accept-offer`
- `denyOffer(id:_:)`: `POST /v1/customer/disputes/{id}/deny-offer`
- `acknowledgeReturnItem(id:_:)`: `POST /v1/customer/disputes/{id}/acknowledge-return-item`
- `provideSupportingInfo(id:_:)`: `POST /v1/customer/disputes/{id}/provide-supporting-info`

### `PayPalContracts.API.V1.Notifications.SimulateEvent`

- `simulate(_:)`: `POST /v1/notifications/simulate-event`

### `PayPalContracts.API.V1.Notifications.VerifyWebhookSignature`

- `verify(_:)`: `POST /v1/notifications/verify-webhook-signature`

### `PayPalContracts.API.V1.Notifications.Webhooks`

- `list(_:)`: `GET /v1/notifications/webhooks`
- `create(_:)`: `POST /v1/notifications/webhooks`
- `get(webhookId:)`: `GET /v1/notifications/webhooks/{webhookId}`
- `update(webhookId:_:)`: `PATCH /v1/notifications/webhooks/{webhookId}`
- `delete(webhookId:)`: `DELETE /v1/notifications/webhooks/{webhookId}`

### `PayPalContracts.API.V1.Notifications.Webhooks.EventTypes`

- `list(webhookId:)`: `GET /v1/notifications/webhooks/{webhookId}/event-types`

### `PayPalContracts.API.V1.Notifications.WebhooksEventTypes`

- `list()`: `GET /v1/notifications/webhooks-event-types`

### `PayPalContracts.API.V1.Notifications.WebhooksEvents`

- `list(_:)`: `GET /v1/notifications/webhooks-events`
- `get(eventId:)`: `GET /v1/notifications/webhooks-events/{eventId}`
- `resend(eventId:_:)`: `POST /v1/notifications/webhooks-events/{eventId}/resend`

### `PayPalContracts.API.V1.Notifications.WebhooksLookup`

- `list()`: `GET /v1/notifications/webhooks-lookup`
- `create()`: `POST /v1/notifications/webhooks-lookup`
- `get(webhookLookupId:)`: `GET /v1/notifications/webhooks-lookup/{webhookLookupId}`
- `delete(webhookLookupId:)`: `DELETE /v1/notifications/webhooks-lookup/{webhookLookupId}`

### `PayPalContracts.API.V1.PaymentExperience.WebProfiles`

- `list()`: `GET /v1/payment-experience/web-profiles`
- `create(_:_:)`: `POST /v1/payment-experience/web-profiles`
- `get(id:)`: `GET /v1/payment-experience/web-profiles/{id}`
- `replace(id:_:)`: `PUT /v1/payment-experience/web-profiles/{id}`
- `update(id:_:)`: `PATCH /v1/payment-experience/web-profiles/{id}`
- `delete(id:)`: `DELETE /v1/payment-experience/web-profiles/{id}`

### `PayPalContracts.API.V1.Payments.Payouts`

- `create(_:_:)`: `POST /v1/payments/payouts`
- `get(id:_:)`: `GET /v1/payments/payouts/{id}`

### `PayPalContracts.API.V1.Payments.PayoutsItem`

- `get(payoutItemId:)`: `GET /v1/payments/payouts-item/{payoutItemId}`
- `cancel(payoutItemId:)`: `POST /v1/payments/payouts-item/{payoutItemId}/cancel`

### `PayPalContracts.API.V1.Reporting.Balances`

- `get(_:)`: `GET /v1/reporting/balances`

### `PayPalContracts.API.V1.Reporting.Transactions`

- `list(_:)`: `GET /v1/reporting/transactions`

### `PayPalContracts.API.V1.Shipping.Trackers`

- `list(_:)`: `GET /v1/shipping/trackers`
- `create(_:)`: `POST /v1/shipping/trackers`
- `get(id:_:)`: `GET /v1/shipping/trackers/{id}`
- `replace(id:_:)`: `PUT /v1/shipping/trackers/{id}`

### `PayPalContracts.API.V1.Shipping.TrackersBatch`

- `create(_:)`: `POST /v1/shipping/trackers-batch`

### `PayPalContracts.API.V2.Checkout.Orders`

- `create(_:_:)`: `POST /v2/checkout/orders`
- `get(id:_:_:)`: `GET /v2/checkout/orders/{id}`
- `update(id:_:_:)`: `PATCH /v2/checkout/orders/{id}`
- `confirmPaymentSource(id:_:_:)`: `POST /v2/checkout/orders/{id}/confirm-payment-source`
- `authorize(id:_:_:)`: `POST /v2/checkout/orders/{id}/authorize`
- `capture(id:_:_:)`: `POST /v2/checkout/orders/{id}/capture`
- `track(id:_:_:)`: `POST /v2/checkout/orders/{id}/track`

### `PayPalContracts.API.V2.Checkout.Orders.OrderUpdateCallback`

- `create(_:)`: `POST /v2/checkout/orders/order-update-callback`

### `PayPalContracts.API.V2.Checkout.Orders.Trackers`

- `update(id:trackerId:_:_:)`: `PATCH /v2/checkout/orders/{id}/trackers/{trackerId}`

### `PayPalContracts.API.V2.Customer.PartnerReferrals`

- `create(_:)`: `POST /v2/customer/partner-referrals`
- `get(partnerReferralId:)`: `GET /v2/customer/partner-referrals/{partnerReferralId}`

### `PayPalContracts.API.V2.Invoicing.AccountingSync.Invoices.Connections`

- `list(id:)`: `GET /v2/invoicing/accounting-sync/invoices/{id}/connections`

### `PayPalContracts.API.V2.Invoicing.AccountingSync.Merchant.Connections`

- `list()`: `GET /v2/invoicing/accounting-sync/merchant/connections`

### `PayPalContracts.API.V2.Invoicing.GenerateNextInvoiceNumber`

- `generate(_:)`: `POST /v2/invoicing/generate-next-invoice-number`

### `PayPalContracts.API.V2.Invoicing.Invoices`

- `list(_:)`: `GET /v2/invoicing/invoices`
- `create(_:)`: `POST /v2/invoicing/invoices`
- `send(invoiceId:_:)`: `POST /v2/invoicing/invoices/{invoiceId}/send`
- `remind(invoiceId:_:)`: `POST /v2/invoicing/invoices/{invoiceId}/remind`
- `cancel(invoiceId:_:)`: `POST /v2/invoicing/invoices/{invoiceId}/cancel`
- `generateQrCode(invoiceId:_:)`: `POST /v2/invoicing/invoices/{invoiceId}/generate-qr-code`
- `get(invoiceId:)`: `GET /v2/invoicing/invoices/{invoiceId}`
- `replace(invoiceId:_:_:)`: `PUT /v2/invoicing/invoices/{invoiceId}`
- `delete(invoiceId:)`: `DELETE /v2/invoicing/invoices/{invoiceId}`

### `PayPalContracts.API.V2.Invoicing.Invoices.Payments`

- `create(invoiceId:_:)`: `POST /v2/invoicing/invoices/{invoiceId}/payments`
- `delete(invoiceId:transactionId:)`: `DELETE /v2/invoicing/invoices/{invoiceId}/payments/{transactionId}`

### `PayPalContracts.API.V2.Invoicing.Invoices.Refunds`

- `create(invoiceId:_:)`: `POST /v2/invoicing/invoices/{invoiceId}/refunds`
- `delete(invoiceId:transactionId:)`: `DELETE /v2/invoicing/invoices/{invoiceId}/refunds/{transactionId}`

### `PayPalContracts.API.V2.Invoicing.SearchInvoices`

- `search(_:_:)`: `POST /v2/invoicing/search-invoices`

### `PayPalContracts.API.V2.Invoicing.Templates`

- `list(_:)`: `GET /v2/invoicing/templates`
- `create(_:)`: `POST /v2/invoicing/templates`
- `get(templateId:)`: `GET /v2/invoicing/templates/{templateId}`
- `replace(templateId:_:)`: `PUT /v2/invoicing/templates/{templateId}`
- `delete(templateId:)`: `DELETE /v2/invoicing/templates/{templateId}`

### `PayPalContracts.API.V2.Payments.Authorizations`

- `get(authorizationId:_:)`: `GET /v2/payments/authorizations/{authorizationId}`
- `capture(authorizationId:_:_:)`: `POST /v2/payments/authorizations/{authorizationId}/capture`
- `reauthorize(authorizationId:_:_:)`: `POST /v2/payments/authorizations/{authorizationId}/reauthorize`
- `void(authorizationId:_:)`: `POST /v2/payments/authorizations/{authorizationId}/void`

### `PayPalContracts.API.V2.Payments.Captures`

- `get(captureId:)`: `GET /v2/payments/captures/{captureId}`
- `refund(captureId:_:_:)`: `POST /v2/payments/captures/{captureId}/refund`

### `PayPalContracts.API.V2.Payments.FindEligibleMethods`

- `find(_:_:)`: `POST /v2/payments/find-eligible-methods`

### `PayPalContracts.API.V2.Payments.Refunds`

- `get(refundId:_:)`: `GET /v2/payments/refunds/{refundId}`

### `PayPalContracts.API.V3.Vault.PaymentTokens`

- `list(_:)`: `GET /v3/vault/payment-tokens`
- `create(_:_:)`: `POST /v3/vault/payment-tokens`
- `get(id:)`: `GET /v3/vault/payment-tokens/{id}`
- `delete(id:)`: `DELETE /v3/vault/payment-tokens/{id}`

### `PayPalContracts.API.V3.Vault.SetupTokens`

- `create(_:_:)`: `POST /v3/vault/setup-tokens`
- `get(id:)`: `GET /v3/vault/setup-tokens/{id}`

## Laws

- `PayPal.API.Laws.reads(_:)`

## Left out

- What PayPal's thirteen descriptions do not state, among them the request for an access token (`POST /v1/oauth2/token`): `PayPal.client(in:token:over:)` sends the token it is given.
- The JSON part that a dispute's evidence may carry beside its file: `provide-evidence` and the like are described with the file alone.
- Keeping and renewing a token, and verifying a webhook's signature without a call to PayPal.

## Notice

`Tests/Fixtures` holds PayPal's own descriptions, 115 operations, copied unchanged from [paypal/paypal-rest-api-specifications](https://github.com/paypal/paypal-rest-api-specifications/tree/1d6f9b9ef2c04cac3e06762addbcb02c5cf93a01/openapi). They keep their own licence, the Apache License 2.0 in `Tests/Fixtures/LICENSE`; the licences of this package cover only what we add. This package is independent of PayPal, which neither makes nor endorses it.

`swift run --traits Generator "Pay Pal Generator" generate --description Tests/Fixtures/checkout_orders_v2.json` writes the code again, and `coverage` in the place of `generate` lists what is missing.
