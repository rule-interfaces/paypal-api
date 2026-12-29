public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RefundPaymentInstruction: Hashable, Sendable, JSON.Coded {
        public var platformFees: [PayPal.RefundPaymentInstruction.PlatformFees]?

        public init(platformFees: [PayPal.RefundPaymentInstruction.PlatformFees]? = nil) {
            self.platformFees = platformFees
        }
    }
}

extension PayPal.RefundPaymentInstruction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlatformFees: Hashable, Sendable, JSON.Coded {
        public var amount: PayPal.Money
        public var payee: PayPal.PaymentsPayeeBase?

        public init(amount: PayPal.Money, payee: PayPal.PaymentsPayeeBase? = nil) {
            self.amount = amount
            self.payee = payee
        }
    }
}
