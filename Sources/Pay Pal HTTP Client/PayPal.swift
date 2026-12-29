#if HTTPClient
    public import HTTP
    public import HTTP_Client
    import IETF_RFC_6750
    public import IETF_RFC_9110
    public import Pay_Pal

    extension PayPal {
        public static func client(
            in environment: PayPal.Environment,
            token: PayPal.Access.Token,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            let bearer: IETF.RFC.`6750`.Bearer
            do throws(IETF.RFC.`6750`.Bearer.Error) {
                bearer = try IETF.RFC.`6750`.Bearer(token: token.description)
            } catch {
                throw .invalidFieldValue(value: "", reason: error.description)
            }
            return try client.origin(environment.origin).bearer(bearer)
        }
    }
#endif
