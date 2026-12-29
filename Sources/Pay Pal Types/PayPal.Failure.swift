public import IETF_RFC_9110
public import Pay_Pal_Types_1

extension PayPal {
    @frozen public enum Failure: Swift.Error, Hashable, Sendable {
        case refused(IETF.RFC.`9110`.Status, name: String?, message: String?, issues: [String], debugID: String?)
        case unreachable
        case unreadable
    }
}
