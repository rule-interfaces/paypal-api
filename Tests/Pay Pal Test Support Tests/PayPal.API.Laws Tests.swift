import Pay_Pal
import Pay_Pal_Test_Support
import Testing

@Suite struct `PayPal.API.Laws Tests` {}

extension `PayPal.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let call: PayPal.API.Call = .v1(.catalogs(.products(.get(.init(productId: "PROD-1")))))
        let api = PayPal.API(sending: { request in
            guard request.target.reference == "/v1/catalogs/products/PROD-1" else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(status: .ok, headers: [], content: #"{"id":"PROD-1"}"#.utf8.map(Byte.init(bitPattern:)))
        })

        #expect(try PayPal.API.router.request(for: call).target.reference == "/v1/catalogs/products/PROD-1")
        #expect(try PayPal.API.Laws.reads(call))
        #expect(try await PayPal.Path(api).v1.catalogs.product("PROD-1").get().id == "PROD-1")
    }
}
