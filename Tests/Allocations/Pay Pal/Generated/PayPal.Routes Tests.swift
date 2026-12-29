#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Pay_Pal
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("PayPalContracts.API.V2.Checkout.Orders.Trackers.Update.route", expected: 3) { Benchmark.consume(PayPalContracts.API.V2.Checkout.Orders.Trackers.Update.route) }
            Self.record("PayPalContracts.API.V2.Checkout.Orders.OrderUpdateCallback.Create.route", expected: 3) {
                Benchmark.consume(PayPalContracts.API.V2.Checkout.Orders.OrderUpdateCallback.Create.route)
            }
            Self.record("PayPalContracts.API.V2.Checkout.Orders.Create.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V2.Checkout.Orders.Create.route) }
            Self.record("PayPalContracts.API.V2.Checkout.Orders.Get.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V2.Checkout.Orders.Get.route) }
            Self.record("PayPalContracts.API.V2.Checkout.Orders.Update.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V2.Checkout.Orders.Update.route) }
            Self.record("PayPalContracts.API.V2.Checkout.Orders.ConfirmPaymentSource.route", expected: 3) { Benchmark.consume(PayPalContracts.API.V2.Checkout.Orders.ConfirmPaymentSource.route) }
            Self.record("PayPalContracts.API.V2.Checkout.Orders.Authorize.route", expected: 3) { Benchmark.consume(PayPalContracts.API.V2.Checkout.Orders.Authorize.route) }
            Self.record("PayPalContracts.API.V2.Checkout.Orders.Capture.route", expected: 3) { Benchmark.consume(PayPalContracts.API.V2.Checkout.Orders.Capture.route) }
            Self.record("PayPalContracts.API.V2.Checkout.Orders.Track.route", expected: 3) { Benchmark.consume(PayPalContracts.API.V2.Checkout.Orders.Track.route) }
            Self.record("PayPalContracts.API.V2.Payments.Authorizations.Get.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V2.Payments.Authorizations.Get.route) }
            Self.record("PayPalContracts.API.V2.Payments.Authorizations.Capture.route", expected: 3) { Benchmark.consume(PayPalContracts.API.V2.Payments.Authorizations.Capture.route) }
            Self.record("PayPalContracts.API.V2.Payments.Authorizations.Reauthorize.route", expected: 3) { Benchmark.consume(PayPalContracts.API.V2.Payments.Authorizations.Reauthorize.route) }
            Self.record("PayPalContracts.API.V2.Payments.Authorizations.Void.route", expected: 3) { Benchmark.consume(PayPalContracts.API.V2.Payments.Authorizations.Void.route) }
            Self.record("PayPalContracts.API.V2.Payments.Captures.Get.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V2.Payments.Captures.Get.route) }
            Self.record("PayPalContracts.API.V2.Payments.Captures.Refund.route", expected: 3) { Benchmark.consume(PayPalContracts.API.V2.Payments.Captures.Refund.route) }
            Self.record("PayPalContracts.API.V2.Payments.FindEligibleMethods.Find.route", expected: 3) { Benchmark.consume(PayPalContracts.API.V2.Payments.FindEligibleMethods.Find.route) }
            Self.record("PayPalContracts.API.V2.Payments.Refunds.Get.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V2.Payments.Refunds.Get.route) }
            Self.record("PayPalContracts.API.V2.Invoicing.Invoices.Payments.Create.route", expected: 3) { Benchmark.consume(PayPalContracts.API.V2.Invoicing.Invoices.Payments.Create.route) }
            Self.record("PayPalContracts.API.V2.Invoicing.Invoices.Payments.Delete.route", expected: 3) { Benchmark.consume(PayPalContracts.API.V2.Invoicing.Invoices.Payments.Delete.route) }
            Self.record("PayPalContracts.API.V2.Invoicing.Invoices.Refunds.Create.route", expected: 3) { Benchmark.consume(PayPalContracts.API.V2.Invoicing.Invoices.Refunds.Create.route) }
            Self.record("PayPalContracts.API.V2.Invoicing.Invoices.Refunds.Delete.route", expected: 3) { Benchmark.consume(PayPalContracts.API.V2.Invoicing.Invoices.Refunds.Delete.route) }
            Self.record("PayPalContracts.API.V2.Invoicing.Invoices.List.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V2.Invoicing.Invoices.List.route) }
            Self.record("PayPalContracts.API.V2.Invoicing.Invoices.Create.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V2.Invoicing.Invoices.Create.route) }
            Self.record("PayPalContracts.API.V2.Invoicing.Invoices.Send.route", expected: 3) { Benchmark.consume(PayPalContracts.API.V2.Invoicing.Invoices.Send.route) }
            Self.record("PayPalContracts.API.V2.Invoicing.Invoices.Remind.route", expected: 3) { Benchmark.consume(PayPalContracts.API.V2.Invoicing.Invoices.Remind.route) }
            Self.record("PayPalContracts.API.V2.Invoicing.Invoices.Cancel.route", expected: 3) { Benchmark.consume(PayPalContracts.API.V2.Invoicing.Invoices.Cancel.route) }
            Self.record("PayPalContracts.API.V2.Invoicing.Invoices.GenerateQrCode.route", expected: 3) { Benchmark.consume(PayPalContracts.API.V2.Invoicing.Invoices.GenerateQrCode.route) }
            Self.record("PayPalContracts.API.V2.Invoicing.Invoices.Get.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V2.Invoicing.Invoices.Get.route) }
            Self.record("PayPalContracts.API.V2.Invoicing.Invoices.Replace.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V2.Invoicing.Invoices.Replace.route) }
            Self.record("PayPalContracts.API.V2.Invoicing.Invoices.Delete.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V2.Invoicing.Invoices.Delete.route) }
            Self.record("PayPalContracts.API.V2.Invoicing.GenerateNextInvoiceNumber.Generate.route", expected: 3) {
                Benchmark.consume(PayPalContracts.API.V2.Invoicing.GenerateNextInvoiceNumber.Generate.route)
            }
            Self.record("PayPalContracts.API.V2.Invoicing.SearchInvoices.Search.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V2.Invoicing.SearchInvoices.Search.route) }
            Self.record("PayPalContracts.API.V2.Invoicing.Templates.List.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V2.Invoicing.Templates.List.route) }
            Self.record("PayPalContracts.API.V2.Invoicing.Templates.Create.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V2.Invoicing.Templates.Create.route) }
            Self.record("PayPalContracts.API.V2.Invoicing.Templates.Get.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V2.Invoicing.Templates.Get.route) }
            Self.record("PayPalContracts.API.V2.Invoicing.Templates.Replace.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V2.Invoicing.Templates.Replace.route) }
            Self.record("PayPalContracts.API.V2.Invoicing.Templates.Delete.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V2.Invoicing.Templates.Delete.route) }
            Self.record("PayPalContracts.API.V2.Invoicing.AccountingSync.Merchant.Connections.List.route", expected: 2) {
                Benchmark.consume(PayPalContracts.API.V2.Invoicing.AccountingSync.Merchant.Connections.List.route)
            }
            Self.record("PayPalContracts.API.V2.Invoicing.AccountingSync.Invoices.Connections.List.route", expected: 3) {
                Benchmark.consume(PayPalContracts.API.V2.Invoicing.AccountingSync.Invoices.Connections.List.route)
            }
            Self.record("PayPalContracts.API.V2.Customer.PartnerReferrals.Create.route", expected: 3) { Benchmark.consume(PayPalContracts.API.V2.Customer.PartnerReferrals.Create.route) }
            Self.record("PayPalContracts.API.V2.Customer.PartnerReferrals.Get.route", expected: 3) { Benchmark.consume(PayPalContracts.API.V2.Customer.PartnerReferrals.Get.route) }
            Self.record("PayPalContracts.API.V3.Vault.PaymentTokens.List.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V3.Vault.PaymentTokens.List.route) }
            Self.record("PayPalContracts.API.V3.Vault.PaymentTokens.Create.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V3.Vault.PaymentTokens.Create.route) }
            Self.record("PayPalContracts.API.V3.Vault.PaymentTokens.Get.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V3.Vault.PaymentTokens.Get.route) }
            Self.record("PayPalContracts.API.V3.Vault.PaymentTokens.Delete.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V3.Vault.PaymentTokens.Delete.route) }
            Self.record("PayPalContracts.API.V3.Vault.SetupTokens.Create.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V3.Vault.SetupTokens.Create.route) }
            Self.record("PayPalContracts.API.V3.Vault.SetupTokens.Get.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V3.Vault.SetupTokens.Get.route) }
            Self.record("PayPalContracts.API.V1.Billing.Plans.List.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V1.Billing.Plans.List.route) }
            Self.record("PayPalContracts.API.V1.Billing.Plans.Create.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V1.Billing.Plans.Create.route) }
            Self.record("PayPalContracts.API.V1.Billing.Plans.Get.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V1.Billing.Plans.Get.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("PayPalContracts.API.V1.Billing.Plans.Update.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V1.Billing.Plans.Update.route) }
            Self.record("PayPalContracts.API.V1.Billing.Plans.Activate.route", expected: 3) { Benchmark.consume(PayPalContracts.API.V1.Billing.Plans.Activate.route) }
            Self.record("PayPalContracts.API.V1.Billing.Plans.Deactivate.route", expected: 3) { Benchmark.consume(PayPalContracts.API.V1.Billing.Plans.Deactivate.route) }
            Self.record("PayPalContracts.API.V1.Billing.Plans.UpdatePricingSchemes.route", expected: 3) { Benchmark.consume(PayPalContracts.API.V1.Billing.Plans.UpdatePricingSchemes.route) }
            Self.record("PayPalContracts.API.V1.Billing.Subscriptions.Transactions.List.route", expected: 3) {
                Benchmark.consume(PayPalContracts.API.V1.Billing.Subscriptions.Transactions.List.route)
            }
            Self.record("PayPalContracts.API.V1.Billing.Subscriptions.Create.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V1.Billing.Subscriptions.Create.route) }
            Self.record("PayPalContracts.API.V1.Billing.Subscriptions.Get.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V1.Billing.Subscriptions.Get.route) }
            Self.record("PayPalContracts.API.V1.Billing.Subscriptions.Update.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V1.Billing.Subscriptions.Update.route) }
            Self.record("PayPalContracts.API.V1.Billing.Subscriptions.Revise.route", expected: 3) { Benchmark.consume(PayPalContracts.API.V1.Billing.Subscriptions.Revise.route) }
            Self.record("PayPalContracts.API.V1.Billing.Subscriptions.Suspend.route", expected: 3) { Benchmark.consume(PayPalContracts.API.V1.Billing.Subscriptions.Suspend.route) }
            Self.record("PayPalContracts.API.V1.Billing.Subscriptions.Cancel.route", expected: 3) { Benchmark.consume(PayPalContracts.API.V1.Billing.Subscriptions.Cancel.route) }
            Self.record("PayPalContracts.API.V1.Billing.Subscriptions.Activate.route", expected: 3) { Benchmark.consume(PayPalContracts.API.V1.Billing.Subscriptions.Activate.route) }
            Self.record("PayPalContracts.API.V1.Billing.Subscriptions.Capture.route", expected: 3) { Benchmark.consume(PayPalContracts.API.V1.Billing.Subscriptions.Capture.route) }
            Self.record("PayPalContracts.API.V1.Catalogs.Products.List.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V1.Catalogs.Products.List.route) }
            Self.record("PayPalContracts.API.V1.Catalogs.Products.Create.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V1.Catalogs.Products.Create.route) }
            Self.record("PayPalContracts.API.V1.Catalogs.Products.Get.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V1.Catalogs.Products.Get.route) }
            Self.record("PayPalContracts.API.V1.Catalogs.Products.Update.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V1.Catalogs.Products.Update.route) }
            Self.record("PayPalContracts.API.V1.Customer.Disputes.List.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V1.Customer.Disputes.List.route) }
            Self.record("PayPalContracts.API.V1.Customer.Disputes.Get.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V1.Customer.Disputes.Get.route) }
            Self.record("PayPalContracts.API.V1.Customer.Disputes.Update.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V1.Customer.Disputes.Update.route) }
            Self.record("PayPalContracts.API.V1.Customer.Disputes.ProvideEvidence.route", expected: 3) { Benchmark.consume(PayPalContracts.API.V1.Customer.Disputes.ProvideEvidence.route) }
            Self.record("PayPalContracts.API.V1.Customer.Disputes.Appeal.route", expected: 3) { Benchmark.consume(PayPalContracts.API.V1.Customer.Disputes.Appeal.route) }
            Self.record("PayPalContracts.API.V1.Customer.Disputes.AcceptClaim.route", expected: 3) { Benchmark.consume(PayPalContracts.API.V1.Customer.Disputes.AcceptClaim.route) }
            Self.record("PayPalContracts.API.V1.Customer.Disputes.Adjudicate.route", expected: 3) { Benchmark.consume(PayPalContracts.API.V1.Customer.Disputes.Adjudicate.route) }
            Self.record("PayPalContracts.API.V1.Customer.Disputes.RequireEvidence.route", expected: 3) { Benchmark.consume(PayPalContracts.API.V1.Customer.Disputes.RequireEvidence.route) }
            Self.record("PayPalContracts.API.V1.Customer.Disputes.Escalate.route", expected: 3) { Benchmark.consume(PayPalContracts.API.V1.Customer.Disputes.Escalate.route) }
            Self.record("PayPalContracts.API.V1.Customer.Disputes.SendMessage.route", expected: 3) { Benchmark.consume(PayPalContracts.API.V1.Customer.Disputes.SendMessage.route) }
            Self.record("PayPalContracts.API.V1.Customer.Disputes.MakeOffer.route", expected: 3) { Benchmark.consume(PayPalContracts.API.V1.Customer.Disputes.MakeOffer.route) }
            Self.record("PayPalContracts.API.V1.Customer.Disputes.AcceptOffer.route", expected: 3) { Benchmark.consume(PayPalContracts.API.V1.Customer.Disputes.AcceptOffer.route) }
            Self.record("PayPalContracts.API.V1.Customer.Disputes.DenyOffer.route", expected: 3) { Benchmark.consume(PayPalContracts.API.V1.Customer.Disputes.DenyOffer.route) }
            Self.record("PayPalContracts.API.V1.Customer.Disputes.AcknowledgeReturnItem.route", expected: 3) {
                Benchmark.consume(PayPalContracts.API.V1.Customer.Disputes.AcknowledgeReturnItem.route)
            }
            Self.record("PayPalContracts.API.V1.Customer.Disputes.ProvideSupportingInfo.route", expected: 3) {
                Benchmark.consume(PayPalContracts.API.V1.Customer.Disputes.ProvideSupportingInfo.route)
            }
            Self.record("PayPalContracts.API.V1.Payments.Payouts.Create.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V1.Payments.Payouts.Create.route) }
            Self.record("PayPalContracts.API.V1.Payments.Payouts.Get.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V1.Payments.Payouts.Get.route) }
            Self.record("PayPalContracts.API.V1.Payments.PayoutsItem.Get.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V1.Payments.PayoutsItem.Get.route) }
            Self.record("PayPalContracts.API.V1.Payments.PayoutsItem.Cancel.route", expected: 3) { Benchmark.consume(PayPalContracts.API.V1.Payments.PayoutsItem.Cancel.route) }
            Self.record("PayPalContracts.API.V1.Reporting.Transactions.List.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V1.Reporting.Transactions.List.route) }
            Self.record("PayPalContracts.API.V1.Reporting.Balances.Get.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V1.Reporting.Balances.Get.route) }
            Self.record("PayPalContracts.API.V1.Shipping.TrackersBatch.Create.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V1.Shipping.TrackersBatch.Create.route) }
            Self.record("PayPalContracts.API.V1.Shipping.Trackers.List.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V1.Shipping.Trackers.List.route) }
            Self.record("PayPalContracts.API.V1.Shipping.Trackers.Create.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V1.Shipping.Trackers.Create.route) }
            Self.record("PayPalContracts.API.V1.Shipping.Trackers.Get.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V1.Shipping.Trackers.Get.route) }
            Self.record("PayPalContracts.API.V1.Shipping.Trackers.Replace.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V1.Shipping.Trackers.Replace.route) }
            Self.record("PayPalContracts.API.V1.Notifications.Webhooks.EventTypes.List.route", expected: 3) { Benchmark.consume(PayPalContracts.API.V1.Notifications.Webhooks.EventTypes.List.route) }
            Self.record("PayPalContracts.API.V1.Notifications.Webhooks.List.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V1.Notifications.Webhooks.List.route) }
            Self.record("PayPalContracts.API.V1.Notifications.Webhooks.Create.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V1.Notifications.Webhooks.Create.route) }
            Self.record("PayPalContracts.API.V1.Notifications.Webhooks.Get.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V1.Notifications.Webhooks.Get.route) }
            Self.record("PayPalContracts.API.V1.Notifications.Webhooks.Update.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V1.Notifications.Webhooks.Update.route) }
            Self.record("PayPalContracts.API.V1.Notifications.Webhooks.Delete.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V1.Notifications.Webhooks.Delete.route) }
            Self.record("PayPalContracts.API.V1.Notifications.WebhooksLookup.List.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V1.Notifications.WebhooksLookup.List.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("PayPalContracts.API.V1.Notifications.WebhooksLookup.Create.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V1.Notifications.WebhooksLookup.Create.route) }
            Self.record("PayPalContracts.API.V1.Notifications.WebhooksLookup.Get.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V1.Notifications.WebhooksLookup.Get.route) }
            Self.record("PayPalContracts.API.V1.Notifications.WebhooksLookup.Delete.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V1.Notifications.WebhooksLookup.Delete.route) }
            Self.record("PayPalContracts.API.V1.Notifications.VerifyWebhookSignature.Verify.route", expected: 3) {
                Benchmark.consume(PayPalContracts.API.V1.Notifications.VerifyWebhookSignature.Verify.route)
            }
            Self.record("PayPalContracts.API.V1.Notifications.WebhooksEventTypes.List.route", expected: 3) { Benchmark.consume(PayPalContracts.API.V1.Notifications.WebhooksEventTypes.List.route) }
            Self.record("PayPalContracts.API.V1.Notifications.WebhooksEvents.List.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V1.Notifications.WebhooksEvents.List.route) }
            Self.record("PayPalContracts.API.V1.Notifications.WebhooksEvents.Get.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V1.Notifications.WebhooksEvents.Get.route) }
            Self.record("PayPalContracts.API.V1.Notifications.WebhooksEvents.Resend.route", expected: 3) { Benchmark.consume(PayPalContracts.API.V1.Notifications.WebhooksEvents.Resend.route) }
            Self.record("PayPalContracts.API.V1.Notifications.SimulateEvent.Simulate.route", expected: 2) { Benchmark.consume(PayPalContracts.API.V1.Notifications.SimulateEvent.Simulate.route) }
            Self.record("PayPalContracts.API.V1.PaymentExperience.WebProfiles.List.route", expected: 3) { Benchmark.consume(PayPalContracts.API.V1.PaymentExperience.WebProfiles.List.route) }
            Self.record("PayPalContracts.API.V1.PaymentExperience.WebProfiles.Create.route", expected: 3) { Benchmark.consume(PayPalContracts.API.V1.PaymentExperience.WebProfiles.Create.route) }
            Self.record("PayPalContracts.API.V1.PaymentExperience.WebProfiles.Get.route", expected: 3) { Benchmark.consume(PayPalContracts.API.V1.PaymentExperience.WebProfiles.Get.route) }
            Self.record("PayPalContracts.API.V1.PaymentExperience.WebProfiles.Replace.route", expected: 3) { Benchmark.consume(PayPalContracts.API.V1.PaymentExperience.WebProfiles.Replace.route) }
            Self.record("PayPalContracts.API.V1.PaymentExperience.WebProfiles.Update.route", expected: 3) { Benchmark.consume(PayPalContracts.API.V1.PaymentExperience.WebProfiles.Update.route) }
            Self.record("PayPalContracts.API.V1.PaymentExperience.WebProfiles.Delete.route", expected: 3) { Benchmark.consume(PayPalContracts.API.V1.PaymentExperience.WebProfiles.Delete.route) }
        }
    }
#endif
