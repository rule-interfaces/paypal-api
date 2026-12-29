public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoicingItem: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var quantity: String
        public var unitAmount: PayPal.Money
        public var id: String?
        public var description: String?
        public var tax: PayPal.Tax?
        public var itemDate: String?
        public var discount: PayPal.Discount?
        public var unitOfMeasure: PayPal.InvoicingItem.UnitOfMeasure?

        public init(
            name: String,
            quantity: String,
            unitAmount: PayPal.Money,
            id: String? = nil,
            description: String? = nil,
            tax: PayPal.Tax? = nil,
            itemDate: String? = nil,
            discount: PayPal.Discount? = nil,
            unitOfMeasure: PayPal.InvoicingItem.UnitOfMeasure? = nil
        ) {
            self.name = name
            self.quantity = quantity
            self.unitAmount = unitAmount
            self.id = id
            self.description = description
            self.tax = tax
            self.itemDate = itemDate
            self.discount = discount
            self.unitOfMeasure = unitOfMeasure
        }
    }
}

extension PayPal.InvoicingItem.UnitOfMeasure {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "QUANTITY": .quantity
            case "HOURS": .hours
            case "AMOUNT": .amount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .quantity: "QUANTITY"
        case .hours: "HOURS"
        case .amount: "AMOUNT"
        case .other(let value): value
        }
    }
}

extension PayPal.InvoicingItem {
    public enum UnitOfMeasure: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case quantity
        case hours
        case amount
        case other(String)
    }
}
