import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import JSON
import Pay_Pal
import Pay_Pal_Test_Support
import Testing

@Suite struct `PayPal.API Tests` {}

extension `PayPal.API Tests` {
    static func text(_ content: [Byte]?) -> Swift.String {
        Swift::String(decoding: (content ?? []).map(\.bitPattern), as: UTF8.self)
    }

    static func json(_ text: Swift.String) throws -> JSON {
        let bytes = text.utf8.map(Byte.init(bitPattern:))
        return try JSON.coder.parse(bytes.span)
    }

    static func members(_ json: JSON) -> [Swift.String: JSON] {
        Dictionary(uniqueKeysWithValues: (json.object ?? []).map { ($0.key, $0.value) })
    }

    static func answering(_ status: IETF.RFC.`9110`.Status, _ body: Swift.String) -> PayPal.Path {
        PayPal.Path(
            PayPal.API(sending: { _ in
                HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            })
        )
    }

    @Test
    func `the example of a product is read, sent and written back`() throws {
        let example =
            #"{"name":"Video Streaming Service","description":"Video streaming service","type":"SERVICE","category":"SOFTWARE","image_url":"https://example.com/streaming.jpg","home_url":"https://example.com/home"}"#
        let body = try PayPal.API.V1.Catalogs.Products.Request.Create.coder.parse(json: Self.json(example))
        let call = PayPal.API.Call.v1(.catalogs(.products(.create(.init(.init(), body)))))
        let sent = try PayPal.API.router.request(for: call)

        #expect(sent.method == .post)
        #expect(sent.target.reference == "/v1/catalogs/products")
        #expect(sent.headers[.contentType].map(\.text) == ["application/json"])
        #expect(try Self.members(Self.json(Self.text(sent.content))) == Self.members(Self.json(example)))
        #expect(try PayPal.API.Laws.reads(call))
    }

    @Test
    func `the example of an order is read and written back`() throws {
        let example = #"{"purchase_units":[{"amount":{"currency_code":"USD","value":"100.00"}}],"intent":"CAPTURE"}"#
        let order = try PayPal.API.V2.Checkout.Orders.Request.Create.coder.parse(json: Self.json(example))

        #expect(order.intent == .capture)
        #expect(order.purchaseUnits.first?.amount.value == "100.00")
        #expect(try Self.members(PayPal.API.V2.Checkout.Orders.Request.Create.coder.json(order)) == Self.members(Self.json(example)))
    }

    @Test
    func `an order is asked for at its own address`() async throws {
        let order = Self.answering(.ok, #"{"id":"5O190127TN364715T","status":"CREATED"}"#)
        let call = PayPal.API.Call.v2(.checkout(.orders(.get(.init(id: "5O190127TN364715T", .init(), .init())))))

        #expect(try PayPal.API.router.request(for: call).target.reference == "/v2/checkout/orders/5O190127TN364715T")
        #expect(try PayPal.API.Laws.reads(call))
        #expect(try await order.v2.checkout.order("5O190127TN364715T").get().id == "5O190127TN364715T")
    }

    @Test
    func `a refusal gives PayPal's name, words, issues and debug id`() async {
        let body =
            #"{"name":"UNPROCESSABLE_ENTITY","details":[{"field":"/purchase_units","issue":"MISSING_SHIPPING_ADDRESS"}],"message":"The requested action could not be performed.","debug_id":"f200264a4e02a"}"#
        let api = Self.answering(.unprocessableContent, body)

        await #expect(
            throws: PayPal.Failure.refused(
                .unprocessableContent,
                name: "UNPROCESSABLE_ENTITY",
                message: "The requested action could not be performed.",
                issues: ["MISSING_SHIPPING_ADDRESS"],
                debugID: "f200264a4e02a"
            )
        ) {
            _ = try await api.v1.catalogs.products.list()
        }
    }

    @Test
    func `a refusal is written as it is read`() throws {
        let failure = PayPal.Failure.refused(.badRequest, name: "INVALID_REQUEST", message: "no intent", issues: ["MISSING"], debugID: "1")
        var response = HTTP.Router.Response(status: .ok)
        try PayPal.Failure.refusal.serialize(failure, into: &response)

        #expect(try PayPal.Failure.refusal.parse(&response) == failure)
    }

    @Test
    func `a transport that fails gives unreachable`() async {
        struct Offline: Swift.Error {}
        let api = PayPal.API(sending: { _ async throws(Offline) -> HTTP.Router.Response in throw Offline() })

        await #expect(throws: PayPal.Failure.unreachable) {
            _ = try await PayPal.Path(api).v1.catalogs.products.list()
        }
    }

    @Test
    func `a reply that cannot be read gives unreadable`() async {
        await #expect(throws: PayPal.Failure.unreadable) {
            _ = try await Self.answering(.ok, "Bad Gateway").v1.catalogs.products.list()
        }
    }
}
