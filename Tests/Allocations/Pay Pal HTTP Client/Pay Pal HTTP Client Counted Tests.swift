#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Pay_Pal
    import Pay_Pal_HTTP_Client
    import Testing

    extension Allocations {
        @Test
        func `Origin of an environment`() {
            let environment = PayPal.Environment.sandbox
            Self.record("PayPal.Environment.origin", expected: 2) {
                Benchmark.consume(environment.origin)
            }
        }

        @Test
        func `Client with the token`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let token: PayPal.Access.Token = "token"
            Self.record("PayPal.client(in:token:over:)", expected: 13) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try PayPal.client(in: .live, token: token, over: network))
                } catch {}
            }
        }
    }
#endif
