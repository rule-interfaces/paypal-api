import Coder_Macros
public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CardSupplementaryData: Hashable, Sendable, JSON.Coded {
        @Named("level_2")
        public var level2: PayPal.Level2CardProcessingData?
        @Named("level_3")
        public var level3: PayPal.Level3CardProcessingData?

        public init(level2: PayPal.Level2CardProcessingData? = nil, level3: PayPal.Level3CardProcessingData? = nil) {
            self.level2 = level2
            self.level3 = level3
        }
    }
}
