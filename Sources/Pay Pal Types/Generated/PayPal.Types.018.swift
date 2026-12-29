public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactNameAddress: Hashable, Sendable, JSON.Coded {
        public var businessName: String?
        public var name: PayPal.InvoicingName?
        public var address: PayPal.InvoicingAddressPortable?

        public init(businessName: String? = nil, name: PayPal.InvoicingName? = nil, address: PayPal.InvoicingAddressPortable? = nil) {
            self.businessName = businessName
            self.name = name
            self.address = address
        }
    }
}
