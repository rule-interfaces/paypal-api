public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LegalConsent: Hashable, Sendable, JSON.Coded {
        public let type: PayPal.LegalConsent.TypeValue
        public var granted: Bool

        public init(granted: Bool) {
            self.granted = granted
            self.type = .shareDataConsent
        }

        private init(type: PayPal.LegalConsent.TypeValue, granted: Bool) {
            self.type = type
            self.granted = granted
        }
    }
}

extension PayPal.LegalConsent.TypeValue {
    public var description: String { rawValue }
}

extension PayPal.LegalConsent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case shareDataConsent = "SHARE_DATA_CONSENT"
    }
}
