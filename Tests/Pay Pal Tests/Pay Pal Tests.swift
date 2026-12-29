#if HTTPClient
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_9110
    import Pay_Pal
    import Pay_Pal_HTTP_Client
    import Synchronization
    import Testing

    @Suite struct `PayPal Tests` {}

    extension `PayPal Tests` {
        @Test(arguments: [
            (PayPal.Environment.sandbox, "https://api-m.sandbox.paypal.com"),
            (PayPal.Environment.live, "https://api-m.paypal.com"),
        ])
        func `the client sends a whole request to the environment, with the token`(
            environment: PayPal.Environment,
            origin: Swift.String
        ) async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .created, headers: [], content: #"{"id":"PROD-1"}"#.utf8.map(Byte.init(bitPattern:)))
            }
            let client = try PayPal.client(in: environment, token: "token", over: network)
            _ = try await PayPal.Path(PayPal.API(over: client)).v1.catalogs.products.create(.init(), .init(name: "Video Streaming Service", type: .service))
            let request = try #require(asked.withLock { $0.first })

            #expect(request.method == .post)
            #expect(request.target.reference == "\(origin)/v1/catalogs/products")
            #expect(request.headers[.authorization].map(\.text) == ["Bearer token"])
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(
                Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
                    == #"{"name":"Video Streaming Service","type":"SERVICE"}"#
            )
        }
    }
#endif
