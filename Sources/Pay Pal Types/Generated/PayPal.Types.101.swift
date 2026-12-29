public import JSON
public import JSON_Macros
public import Pay_Pal_Types_1

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BeneficialOwners: Hashable, Sendable, JSON.Coded {
        public var individualBeneficialOwners: [PayPal.IndividualBeneficialOwner]?
        public var businessBeneficialOwners: [PayPal.BusinessBeneficialOwner]?

        public init(individualBeneficialOwners: [PayPal.IndividualBeneficialOwner]? = nil, businessBeneficialOwners: [PayPal.BusinessBeneficialOwner]? = nil) {
            self.individualBeneficialOwners = individualBeneficialOwners
            self.businessBeneficialOwners = businessBeneficialOwners
        }
    }
}
