public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPalContracts.API.V1.Customer {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Disputes: Disputes.Interface, Sendable {
        public protocol Interface {
            func list(_ query: PayPalContracts.API.V1.Customer.Disputes.Request.ListQuery) async throws(PayPal.Failure) -> PayPal.DisputeSearch
            func get(id: String) async throws(PayPal.Failure) -> PayPal.Dispute
            func update(id: String, _ request: [PayPal.Patch]) async throws(PayPal.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, PayPal.SubsequentAction?>
            func provideEvidence(id: String, _ request: PayPalContracts.API.V1.Customer.Disputes.Request.ProvideEvidence) async throws(PayPal.Failure) -> PayPal.SubsequentAction
            func appeal(id: String, _ request: PayPalContracts.API.V1.Customer.Disputes.Request.Appeal) async throws(PayPal.Failure) -> PayPal.SubsequentAction
            func acceptClaim(id: String, _ request: PayPalContracts.API.V1.Customer.Disputes.Request.AcceptClaim) async throws(PayPal.Failure) -> PayPal.SubsequentAction
            func adjudicate(id: String, _ request: PayPalContracts.API.V1.Customer.Disputes.Request.Adjudicate) async throws(PayPal.Failure) -> PayPal.SubsequentAction
            func requireEvidence(id: String, _ request: PayPalContracts.API.V1.Customer.Disputes.Request.RequireEvidence) async throws(PayPal.Failure) -> PayPal.SubsequentAction
            func escalate(id: String, _ request: PayPalContracts.API.V1.Customer.Disputes.Request.Escalate) async throws(PayPal.Failure) -> PayPal.EscalateResponse
            func sendMessage(id: String, _ request: PayPalContracts.API.V1.Customer.Disputes.Request.SendMessage) async throws(PayPal.Failure) -> PayPal.SubsequentAction
            func makeOffer(id: String, _ request: PayPalContracts.API.V1.Customer.Disputes.Request.MakeOffer) async throws(PayPal.Failure) -> PayPal.SubsequentAction
            func acceptOffer(
                id: String,
                _ request: PayPalContracts.API.V1.Customer.Disputes.Request.AcceptOffer
            ) async throws(PayPal.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, PayPal.SubsequentAction>
            func denyOffer(id: String, _ request: PayPalContracts.API.V1.Customer.Disputes.Request.DenyOffer) async throws(PayPal.Failure) -> PayPal.SubsequentAction
            func acknowledgeReturnItem(id: String, _ request: PayPalContracts.API.V1.Customer.Disputes.Request.AcknowledgeReturnItem) async throws(PayPal.Failure) -> PayPal.SubsequentAction
            func provideSupportingInfo(id: String, _ request: PayPalContracts.API.V1.Customer.Disputes.Request.ProvideSupportingInfo) async throws(PayPal.Failure) -> PayPal.SubsequentAction
        }
    }
}

extension PayPalContracts.API.V1.Customer.Disputes: HTTP.Interface {}

extension PayPalContracts.API.V1.Customer.Disputes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/customer/disputes"
        HTTP.Query.form(PayPalContracts.API.V1.Customer.Disputes.Request.ListQuery.self)
    }
}

extension PayPalContracts.API.V1.Customer.Disputes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/customer/disputes"
        \.id
    }
}

extension PayPalContracts.API.V1.Customer.Disputes.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/customer/disputes"
        \.id
        HTTP.Body.json([PayPal.Patch].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Optional<HTTP.Reply.JSON<PayPal.SubsequentAction.Codec>>>, PayPal.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Optional(HTTP.Reply.JSON(PayPal.SubsequentAction.coder))), or: PayPal.Failure.refusal)
    }
}

extension PayPalContracts.API.V1.Customer.Disputes.ProvideEvidence: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/customer/disputes"
        \.id
        "provide-evidence"
        HTTP.Body.multipart(PayPalContracts.API.V1.Customer.Disputes.Request.ProvideEvidence.self)
    }
}

extension PayPalContracts.API.V1.Customer.Disputes.Appeal: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/customer/disputes"
        \.id
        "appeal"
        HTTP.Body.multipart(PayPalContracts.API.V1.Customer.Disputes.Request.Appeal.self)
    }
}

extension PayPalContracts.API.V1.Customer.Disputes.AcceptClaim: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/customer/disputes"
        \.id
        "accept-claim"
        HTTP.Body.multipart(PayPalContracts.API.V1.Customer.Disputes.Request.AcceptClaim.self)
    }
}

extension PayPalContracts.API.V1.Customer.Disputes.Adjudicate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/customer/disputes"
        \.id
        "adjudicate"
        HTTP.Body.json(PayPalContracts.API.V1.Customer.Disputes.Request.Adjudicate.self)
    }
}

extension PayPalContracts.API.V1.Customer.Disputes.RequireEvidence: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/customer/disputes"
        \.id
        "require-evidence"
        HTTP.Body.json(PayPalContracts.API.V1.Customer.Disputes.Request.RequireEvidence.self)
    }
}

extension PayPalContracts.API.V1.Customer.Disputes.Escalate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/customer/disputes"
        \.id
        "escalate"
        HTTP.Body.json(PayPalContracts.API.V1.Customer.Disputes.Request.Escalate.self)
    }
}

extension PayPalContracts.API.V1.Customer.Disputes.SendMessage: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/customer/disputes"
        \.id
        "send-message"
        HTTP.Body.multipart(PayPalContracts.API.V1.Customer.Disputes.Request.SendMessage.self)
    }
}

extension PayPalContracts.API.V1.Customer.Disputes.MakeOffer: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/customer/disputes"
        \.id
        "make-offer"
        HTTP.Body.json(PayPalContracts.API.V1.Customer.Disputes.Request.MakeOffer.self)
    }
}

extension PayPalContracts.API.V1.Customer.Disputes.AcceptOffer: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/customer/disputes"
        \.id
        "accept-offer"
        HTTP.Body.json(PayPalContracts.API.V1.Customer.Disputes.Request.AcceptOffer.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<PayPal.SubsequentAction.Codec>>, PayPal.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(PayPal.SubsequentAction.coder)), or: PayPal.Failure.refusal)
    }
}

extension PayPalContracts.API.V1.Customer.Disputes.DenyOffer: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/customer/disputes"
        \.id
        "deny-offer"
        HTTP.Body.json(PayPalContracts.API.V1.Customer.Disputes.Request.DenyOffer.self)
    }
}

extension PayPalContracts.API.V1.Customer.Disputes.AcknowledgeReturnItem: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/customer/disputes"
        \.id
        "acknowledge-return-item"
        HTTP.Body.multipart(PayPalContracts.API.V1.Customer.Disputes.Request.AcknowledgeReturnItem.self)
    }
}

extension PayPalContracts.API.V1.Customer.Disputes.ProvideSupportingInfo: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/customer/disputes"
        \.id
        "provide-supporting-info"
        HTTP.Body.multipart(PayPalContracts.API.V1.Customer.Disputes.Request.ProvideSupportingInfo.self)
    }
}

extension PayPalContracts.API.V1.Customer.Disputes {
    public enum Request {}
}

extension PayPalContracts.API.V1.Customer.Disputes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var startTime: String?
        public var disputedTransactionId: String?
        public var pageSize: Int64?
        public var nextPageToken: String?
        public var disputeState: String?
        public var updateTimeBefore: String?
        public var updateTimeAfter: String?

        public init(
            startTime: String? = nil,
            disputedTransactionId: String? = nil,
            pageSize: Int64? = nil,
            nextPageToken: String? = nil,
            disputeState: String? = nil,
            updateTimeBefore: String? = nil,
            updateTimeAfter: String? = nil
        ) {
            self.startTime = startTime
            self.disputedTransactionId = disputedTransactionId
            self.pageSize = pageSize
            self.nextPageToken = nextPageToken
            self.disputeState = disputeState
            self.updateTimeBefore = updateTimeBefore
            self.updateTimeAfter = updateTimeAfter
        }
    }
}

extension PayPalContracts.API.V1.Customer.Disputes.Request {
    public struct ProvideEvidence: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var evidenceFile: HTTP.Body.Multipart.File?

        public init(evidenceFile: HTTP.Body.Multipart.File? = nil) {
            self.evidenceFile = evidenceFile
        }
    }
}

extension PayPalContracts.API.V1.Customer.Disputes.Request {
    public struct Appeal: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var evidenceFile: HTTP.Body.Multipart.File?

        public init(evidenceFile: HTTP.Body.Multipart.File? = nil) {
            self.evidenceFile = evidenceFile
        }
    }
}

extension PayPalContracts.API.V1.Customer.Disputes.Request {
    public struct AcceptClaim: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var acceptClaimDocument: HTTP.Body.Multipart.File?

        public init(acceptClaimDocument: HTTP.Body.Multipart.File? = nil) {
            self.acceptClaimDocument = acceptClaimDocument
        }
    }
}

extension PayPalContracts.API.V1.Customer.Disputes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Adjudicate: Hashable, Sendable, JSON.Coded {
        public var adjudicationOutcome: PayPalContracts.API.V1.Customer.Disputes.Request.Adjudicate.AdjudicationOutcome

        public init(adjudicationOutcome: PayPalContracts.API.V1.Customer.Disputes.Request.Adjudicate.AdjudicationOutcome) {
            self.adjudicationOutcome = adjudicationOutcome
        }
    }
}

extension PayPalContracts.API.V1.Customer.Disputes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequireEvidence: Hashable, Sendable, JSON.Coded {
        public var action: PayPalContracts.API.V1.Customer.Disputes.Request.RequireEvidence.Action

        public init(action: PayPalContracts.API.V1.Customer.Disputes.Request.RequireEvidence.Action) {
            self.action = action
        }
    }
}

extension PayPalContracts.API.V1.Customer.Disputes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Escalate: Hashable, Sendable, JSON.Coded {
        public var note: String?
        public var buyerEscalationReason: JSON?

        public init(note: String? = nil, buyerEscalationReason: JSON? = nil) {
            self.note = note
            self.buyerEscalationReason = buyerEscalationReason
        }
    }
}

extension PayPalContracts.API.V1.Customer.Disputes.Request {
    public struct SendMessage: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var messageDocument: HTTP.Body.Multipart.File?

        public init(messageDocument: HTTP.Body.Multipart.File? = nil) {
            self.messageDocument = messageDocument
        }
    }
}

extension PayPalContracts.API.V1.Customer.Disputes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MakeOffer: Hashable, Sendable, JSON.Coded {
        public var note: String
        public var offerType: PayPalContracts.API.V1.Customer.Disputes.Request.MakeOffer.OfferType
        public var offerAmount: PayPal.Money?
        public var returnShippingAddress: PayPal.InvoicingAddressPortable?
        public var invoiceId: String?

        public init(
            note: String,
            offerType: PayPalContracts.API.V1.Customer.Disputes.Request.MakeOffer.OfferType,
            offerAmount: PayPal.Money? = nil,
            returnShippingAddress: PayPal.InvoicingAddressPortable? = nil,
            invoiceId: String? = nil
        ) {
            self.note = note
            self.offerType = offerType
            self.offerAmount = offerAmount
            self.returnShippingAddress = returnShippingAddress
            self.invoiceId = invoiceId
        }
    }
}

extension PayPalContracts.API.V1.Customer.Disputes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AcceptOffer: Hashable, Sendable, JSON.Coded {
        public var note: String?

        public init(note: String? = nil) {
            self.note = note
        }
    }
}

extension PayPalContracts.API.V1.Customer.Disputes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DenyOffer: Hashable, Sendable, JSON.Coded {
        public var note: String

        public init(note: String) {
            self.note = note
        }
    }
}

extension PayPalContracts.API.V1.Customer.Disputes.Request {
    public struct AcknowledgeReturnItem: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var acknowledgementDocument: HTTP.Body.Multipart.File?

        public init(acknowledgementDocument: HTTP.Body.Multipart.File? = nil) {
            self.acknowledgementDocument = acknowledgementDocument
        }
    }
}

extension PayPalContracts.API.V1.Customer.Disputes.Request {
    public struct ProvideSupportingInfo: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var supportingDocument: HTTP.Body.Multipart.File?

        public init(supportingDocument: HTTP.Body.Multipart.File? = nil) {
            self.supportingDocument = supportingDocument
        }
    }
}

extension PayPalContracts.API.V1.Customer.Disputes.Request.ProvideEvidence {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(evidenceFile: files["evidence-file"]?.first)
    }

    public var values: Values { .init() }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["evidence-file"] = evidenceFile.map { [$0] }
        return parts
    }
}

extension PayPalContracts.API.V1.Customer.Disputes.Request.ProvideEvidence {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {

        public init() {
        }
    }
}

extension PayPalContracts.API.V1.Customer.Disputes.Request.Appeal {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(evidenceFile: files["evidence-file"]?.first)
    }

    public var values: Values { .init() }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["evidence-file"] = evidenceFile.map { [$0] }
        return parts
    }
}

extension PayPalContracts.API.V1.Customer.Disputes.Request.Appeal {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {

        public init() {
        }
    }
}

extension PayPalContracts.API.V1.Customer.Disputes.Request.AcceptClaim {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(acceptClaimDocument: files["accept-claim-document"]?.first)
    }

    public var values: Values { .init() }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["accept-claim-document"] = acceptClaimDocument.map { [$0] }
        return parts
    }
}

extension PayPalContracts.API.V1.Customer.Disputes.Request.AcceptClaim {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {

        public init() {
        }
    }
}

extension PayPalContracts.API.V1.Customer.Disputes.Request.Adjudicate.AdjudicationOutcome {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BUYER_FAVOR": .buyerFavor
            case "SELLER_FAVOR": .sellerFavor
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .buyerFavor: "BUYER_FAVOR"
        case .sellerFavor: "SELLER_FAVOR"
        case .other(let value): value
        }
    }
}

extension PayPalContracts.API.V1.Customer.Disputes.Request.Adjudicate {
    public enum AdjudicationOutcome: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buyerFavor
        case sellerFavor
        case other(String)
    }
}

extension PayPalContracts.API.V1.Customer.Disputes.Request.RequireEvidence.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BUYER_EVIDENCE": .buyerEvidence
            case "SELLER_EVIDENCE": .sellerEvidence
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .buyerEvidence: "BUYER_EVIDENCE"
        case .sellerEvidence: "SELLER_EVIDENCE"
        case .other(let value): value
        }
    }
}

extension PayPalContracts.API.V1.Customer.Disputes.Request.RequireEvidence {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buyerEvidence
        case sellerEvidence
        case other(String)
    }
}

extension PayPalContracts.API.V1.Customer.Disputes.Request.SendMessage {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(messageDocument: files["message_document"]?.first)
    }

    public var values: Values { .init() }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["message_document"] = messageDocument.map { [$0] }
        return parts
    }
}

extension PayPalContracts.API.V1.Customer.Disputes.Request.SendMessage {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {

        public init() {
        }
    }
}

extension PayPalContracts.API.V1.Customer.Disputes.Request.MakeOffer.OfferType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "REFUND": .refund
            case "REFUND_WITH_RETURN": .refundWithReturn
            case "REFUND_WITH_REPLACEMENT": .refundWithReplacement
            case "REPLACEMENT_WITHOUT_REFUND": .replacementWithoutRefund
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .refund: "REFUND"
        case .refundWithReturn: "REFUND_WITH_RETURN"
        case .refundWithReplacement: "REFUND_WITH_REPLACEMENT"
        case .replacementWithoutRefund: "REPLACEMENT_WITHOUT_REFUND"
        case .other(let value): value
        }
    }
}

extension PayPalContracts.API.V1.Customer.Disputes.Request.MakeOffer {
    public enum OfferType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case refund
        case refundWithReturn
        case refundWithReplacement
        case replacementWithoutRefund
        case other(String)
    }
}

extension PayPalContracts.API.V1.Customer.Disputes.Request.AcknowledgeReturnItem {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(acknowledgementDocument: files["acknowledgement_document"]?.first)
    }

    public var values: Values { .init() }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["acknowledgement_document"] = acknowledgementDocument.map { [$0] }
        return parts
    }
}

extension PayPalContracts.API.V1.Customer.Disputes.Request.AcknowledgeReturnItem {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {

        public init() {
        }
    }
}

extension PayPalContracts.API.V1.Customer.Disputes.Request.ProvideSupportingInfo {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(supportingDocument: files["supporting document"]?.first)
    }

    public var values: Values { .init() }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["supporting document"] = supportingDocument.map { [$0] }
        return parts
    }
}

extension PayPalContracts.API.V1.Customer.Disputes.Request.ProvideSupportingInfo {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {

        public init() {
        }
    }
}
