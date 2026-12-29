import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON
public import Pay_Pal_Types_1

extension PayPal.Failure {
    @frozen public struct Refusal: Sendable {
        public init() {}
    }
}

extension PayPal.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response
    public typealias Output = PayPal.Failure
    public typealias Buffer = HTTP.Router.Response
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> PayPal.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        var explanation: PayPal.Failure.Explanation?
        if let content = input.content, !content.isEmpty {
            do throws(JSON.Error) {
                explanation = try PayPal.Failure.Explanation.coder.parse(content.span)
            } catch {
                explanation = nil
            }
        }
        input.content = nil
        return .refused(
            input.status,
            name: explanation?.code,
            message: explanation?.reason,
            issues: explanation?.issues ?? [],
            debugID: explanation?.trace
        )
    }

    public func serialize(_ output: PayPal.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let status, let name, let message, let issues, let debugID) = output else { throw .unprintable }
        buffer.status = status
        guard name != nil || message != nil || !issues.isEmpty || debugID != nil else {
            buffer.content = nil
            return
        }
        let explanation = PayPal.Failure.Explanation(
            name: name,
            message: message,
            details: issues.isEmpty ? nil : issues.map { .init(issue: $0) },
            trace: debugID
        )
        var text: [UInt8] = []
        do throws(JSON.Error) {
            try PayPal.Failure.Explanation.coder.serialize(explanation, into: &text)
        } catch {
            throw .unprintable
        }
        buffer.content = text.map(Byte.init(bitPattern:))
    }
}

extension PayPal.Failure.Refusal: Swift.Equatable {}
extension PayPal.Failure.Refusal: Swift.Hashable {}
