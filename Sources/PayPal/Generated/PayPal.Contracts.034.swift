public import HTTP
public import HTTP_Router_Interface
public import Interface

extension PayPalContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Catalogs: Catalogs.Interface, Sendable {
        public protocol Interface {
            var products: PayPalContracts.API.V1.Catalogs.Products { get }
        }
    }
}

extension PayPalContracts.API.V1.Catalogs: HTTP.Interface {}
