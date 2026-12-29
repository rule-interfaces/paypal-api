public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cryptocurrency: Hashable, Sendable, JSON.Coded {
        public var assetSymbol: PayPal.Cryptocurrency.AssetSymbol
        public var quantity: String
        public var quantityInSubunits: String?
        public var decimals: Int64?

        public init(assetSymbol: PayPal.Cryptocurrency.AssetSymbol, quantity: String, quantityInSubunits: String? = nil, decimals: Int64? = nil) {
            self.assetSymbol = assetSymbol
            self.quantity = quantity
            self.quantityInSubunits = quantityInSubunits
            self.decimals = decimals
        }
    }
}

extension PayPal.Cryptocurrency.AssetSymbol {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BTC": .btc
            case "ETH": .eth
            case "BCH": .bch
            case "LTC": .ltc
            case "PYUSD": .pyusd
            case "LINK": .link
            case "SOL": .sol
            case "MATIC": .matic
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .btc: "BTC"
        case .eth: "ETH"
        case .bch: "BCH"
        case .ltc: "LTC"
        case .pyusd: "PYUSD"
        case .link: "LINK"
        case .sol: "SOL"
        case .matic: "MATIC"
        case .other(let value): value
        }
    }
}

extension PayPal.Cryptocurrency {
    public enum AssetSymbol: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case btc
        case eth
        case bch
        case ltc
        case pyusd
        case link
        case sol
        case matic
        case other(String)
    }
}
