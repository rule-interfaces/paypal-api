public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultInstructionBase: Hashable, Sendable, JSON.Coded {
        public var storeInVault: String?

        public init(storeInVault: String? = nil) {
            self.storeInVault = storeInVault
        }
    }
}
