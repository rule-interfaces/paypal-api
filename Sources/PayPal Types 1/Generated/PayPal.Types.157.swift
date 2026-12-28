public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V3VaultInstructionBase: Hashable, Sendable, JSON.Coded {
        public let storeInVault: PayPal.V3VaultInstructionBase.StoreInVault

        public init() {
            self.storeInVault = .onSuccess
        }

        private init(storeInVault: PayPal.V3VaultInstructionBase.StoreInVault) {
            self.storeInVault = storeInVault
        }
    }
}

extension PayPal.V3VaultInstructionBase.StoreInVault {
    public var description: String { rawValue }
}

extension PayPal.V3VaultInstructionBase {
    public enum StoreInVault: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case onSuccess = "ON_SUCCESS"
    }
}
