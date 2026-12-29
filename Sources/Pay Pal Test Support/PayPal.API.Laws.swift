public import Pay_Pal

extension PayPal.API {
    public enum Laws {}
}

extension PayPal.API.Laws {
    public static func reads(_ call: PayPal.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: PayPal.API.router)
    }
}
