public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionInfo: Hashable, Sendable, JSON.Coded {
        public var action: PayPal.ActionInfo.Action?
        public var responseOption: String?
        public var mandatory: Bool?

        public init(action: PayPal.ActionInfo.Action? = nil, responseOption: String? = nil, mandatory: Bool? = nil) {
            self.action = action
            self.responseOption = responseOption
            self.mandatory = mandatory
        }
    }
}

extension PayPal.ActionInfo.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACKNOWLEDGE_RETURN_ITEM": .acknowledgeReturnItem
            case "ACCEPT_CLAIM": .acceptClaim
            case "PROVIDE_EVIDENCE": .provideEvidence
            case "APPEAL": .appeal
            case "CANCEL": .cancel
            case "CHANGE_REASON": .changeReason
            case "ESCALATE": .escalate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .acknowledgeReturnItem: "ACKNOWLEDGE_RETURN_ITEM"
        case .acceptClaim: "ACCEPT_CLAIM"
        case .provideEvidence: "PROVIDE_EVIDENCE"
        case .appeal: "APPEAL"
        case .cancel: "CANCEL"
        case .changeReason: "CHANGE_REASON"
        case .escalate: "ESCALATE"
        case .other(let value): value
        }
    }
}

extension PayPal.ActionInfo {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case acknowledgeReturnItem
        case acceptClaim
        case provideEvidence
        case appeal
        case cancel
        case changeReason
        case escalate
        case other(String)
    }
}
