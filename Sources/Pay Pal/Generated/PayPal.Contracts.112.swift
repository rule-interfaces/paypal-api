public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
public import JSON
public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPal.Path.V1.Customer {
    public struct Dispute: Sendable {
        package let contract: PayPalContracts.API
        package let id: String
    }
}

extension PayPal.Path.V1.Customer {
    public func dispute(_ id: String) -> PayPal.Path.V1.Customer.Dispute { .init(contract: contract, id: id) }
}

extension PayPal.Path.V1.Customer.Dispute {
    public func get() async throws(PayPal.Failure) -> PayPal.Dispute { try await self.contract.v1.customer.disputes.get(id: self.id) }

    public func update(_ request: [PayPal.Patch]) async throws(PayPal.Failure) -> PayPal.SubsequentAction? { try await self.contract.v1.customer.disputes.update(id: self.id, request).body }

    public func provideEvidence(evidenceFile: HTTP.Body.Multipart.File? = nil) async throws(PayPal.Failure) -> PayPal.SubsequentAction {
        try await self.contract.v1.customer.disputes.provideEvidence(id: self.id, PayPalContracts.API.V1.Customer.Disputes.Request.ProvideEvidence(evidenceFile: evidenceFile))
    }

    public func appeal(evidenceFile: HTTP.Body.Multipart.File? = nil) async throws(PayPal.Failure) -> PayPal.SubsequentAction {
        try await self.contract.v1.customer.disputes.appeal(id: self.id, PayPalContracts.API.V1.Customer.Disputes.Request.Appeal(evidenceFile: evidenceFile))
    }

    public func acceptClaim(acceptClaimDocument: HTTP.Body.Multipart.File? = nil) async throws(PayPal.Failure) -> PayPal.SubsequentAction {
        try await self.contract.v1.customer.disputes.acceptClaim(id: self.id, PayPalContracts.API.V1.Customer.Disputes.Request.AcceptClaim(acceptClaimDocument: acceptClaimDocument))
    }

    public func adjudicate(adjudicationOutcome: PayPalContracts.API.V1.Customer.Disputes.Request.Adjudicate.AdjudicationOutcome) async throws(PayPal.Failure) -> PayPal.SubsequentAction {
        try await self.contract.v1.customer.disputes.adjudicate(id: self.id, PayPalContracts.API.V1.Customer.Disputes.Request.Adjudicate(adjudicationOutcome: adjudicationOutcome))
    }

    public func requireEvidence(action: PayPalContracts.API.V1.Customer.Disputes.Request.RequireEvidence.Action) async throws(PayPal.Failure) -> PayPal.SubsequentAction {
        try await self.contract.v1.customer.disputes.requireEvidence(id: self.id, PayPalContracts.API.V1.Customer.Disputes.Request.RequireEvidence(action: action))
    }

    public func escalate(note: String? = nil, buyerEscalationReason: JSON? = nil) async throws(PayPal.Failure) -> PayPal.EscalateResponse {
        try await self.contract.v1.customer.disputes.escalate(id: self.id, PayPalContracts.API.V1.Customer.Disputes.Request.Escalate(note: note, buyerEscalationReason: buyerEscalationReason))
    }

    public func sendMessage(messageDocument: HTTP.Body.Multipart.File? = nil) async throws(PayPal.Failure) -> PayPal.SubsequentAction {
        try await self.contract.v1.customer.disputes.sendMessage(id: self.id, PayPalContracts.API.V1.Customer.Disputes.Request.SendMessage(messageDocument: messageDocument))
    }

    public func makeOffer(
        note: String,
        offerType: PayPalContracts.API.V1.Customer.Disputes.Request.MakeOffer.OfferType,
        offerAmount: PayPal.Money? = nil,
        returnShippingAddress: PayPal.InvoicingAddressPortable? = nil,
        invoiceId: String? = nil
    ) async throws(PayPal.Failure) -> PayPal.SubsequentAction {
        try await self.contract.v1.customer.disputes.makeOffer(
            id: self.id,
            PayPalContracts.API.V1.Customer.Disputes.Request.MakeOffer(note: note, offerType: offerType, offerAmount: offerAmount, returnShippingAddress: returnShippingAddress, invoiceId: invoiceId)
        )
    }

    public func acceptOffer(note: String? = nil) async throws(PayPal.Failure) -> PayPal.SubsequentAction {
        try await self.contract.v1.customer.disputes.acceptOffer(id: self.id, PayPalContracts.API.V1.Customer.Disputes.Request.AcceptOffer(note: note)).body
    }

    public func denyOffer(note: String) async throws(PayPal.Failure) -> PayPal.SubsequentAction {
        try await self.contract.v1.customer.disputes.denyOffer(id: self.id, PayPalContracts.API.V1.Customer.Disputes.Request.DenyOffer(note: note))
    }

    public func acknowledgeReturnItem(acknowledgementDocument: HTTP.Body.Multipart.File? = nil) async throws(PayPal.Failure) -> PayPal.SubsequentAction {
        try await self.contract.v1.customer.disputes.acknowledgeReturnItem(
            id: self.id,
            PayPalContracts.API.V1.Customer.Disputes.Request.AcknowledgeReturnItem(acknowledgementDocument: acknowledgementDocument)
        )
    }

    public func provideSupportingInfo(supportingDocument: HTTP.Body.Multipart.File? = nil) async throws(PayPal.Failure) -> PayPal.SubsequentAction {
        try await self.contract.v1.customer.disputes.provideSupportingInfo(id: self.id, PayPalContracts.API.V1.Customer.Disputes.Request.ProvideSupportingInfo(supportingDocument: supportingDocument))
    }

    public func updateReply(_ request: [PayPal.Patch]) async throws(PayPal.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, PayPal.SubsequentAction?> {
        try await self.contract.v1.customer.disputes.update(id: self.id, request)
    }

    public func acceptOfferReply(note: String? = nil) async throws(PayPal.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, PayPal.SubsequentAction> {
        try await self.contract.v1.customer.disputes.acceptOffer(id: self.id, PayPalContracts.API.V1.Customer.Disputes.Request.AcceptOffer(note: note))
    }
}
