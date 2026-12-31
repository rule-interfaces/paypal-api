import Pay_Pal
import Testing

@Suite struct `PayPal.Access.Token Tests` {}

extension `PayPal.Access.Token Tests` {
    @Test
    func `a token made from a string keeps its text`() {
        let text: Swift.String = "A21AAFEpH4PsADK7qSS7pSRsgz"
        let token = PayPal.Access.Token(text)

        #expect(token == PayPal.Access.Token(rawValue: text))
        #expect(token.description == text)
    }
}
