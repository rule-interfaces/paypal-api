public import PayPal_Types

extension PayPal {
    public struct Path: Sendable {
        package let contract: PayPalContracts.API

        public init(_ api: PayPalContracts.API) { contract = api }
    }
}
