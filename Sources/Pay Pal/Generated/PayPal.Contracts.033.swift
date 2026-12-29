public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPalContracts.API.V1.Catalogs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Products: Products.Interface, Sendable {
        public protocol Interface {
            func list(_ query: PayPalContracts.API.V1.Catalogs.Products.Request.ListQuery) async throws(PayPal.Failure) -> PayPal.ProductCollection
            func create(
                _ headers: PayPalContracts.API.V1.Catalogs.Products.Request.CreateHeaders,
                _ request: PayPalContracts.API.V1.Catalogs.Products.Request.Create
            ) async throws(PayPal.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, PayPal.Product>
            func get(productId: String) async throws(PayPal.Failure) -> PayPal.Product
            func update(productId: String, _ request: [PayPal.Patch]) async throws(PayPal.Failure)
        }
    }
}

extension PayPalContracts.API.V1.Catalogs.Products: HTTP.Interface {}

extension PayPalContracts.API.V1.Catalogs.Products.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/catalogs/products"
        HTTP.Query.form(PayPalContracts.API.V1.Catalogs.Products.Request.ListQuery.self)
    }
}

extension PayPalContracts.API.V1.Catalogs.Products.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/catalogs/products"
        HTTP.Header.record(PayPalContracts.API.V1.Catalogs.Products.Request.CreateHeaders.self)
        HTTP.Body.json(PayPalContracts.API.V1.Catalogs.Products.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<PayPal.Product.Codec>>, PayPal.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(PayPal.Product.coder)), or: PayPal.Failure.refusal)
    }
}

extension PayPalContracts.API.V1.Catalogs.Products.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/catalogs/products"
        \.productId
    }
}

extension PayPalContracts.API.V1.Catalogs.Products.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/catalogs/products"
        \.productId
        HTTP.Body.json([PayPal.Patch].self)
    }
}

extension PayPalContracts.API.V1.Catalogs.Products {
    public enum Request {}
}

extension PayPalContracts.API.V1.Catalogs.Products.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var page: Int64?
        public var totalRequired: Bool?

        public init(pageSize: Int64? = nil, page: Int64? = nil, totalRequired: Bool? = nil) {
            self.pageSize = pageSize
            self.page = page
            self.totalRequired = totalRequired
        }
    }
}

extension PayPalContracts.API.V1.Catalogs.Products.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var prefer: String?
        public var payPalRequestId: String?

        public init(prefer: String? = nil, payPalRequestId: String? = nil) {
            self.prefer = prefer
            self.payPalRequestId = payPalRequestId
        }
    }
}

extension PayPalContracts.API.V1.Catalogs.Products.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: PayPalContracts.API.V1.Catalogs.Products.Request.Create.TypeValue
        public var id: String?
        public var description: String?
        public var category: PayPalContracts.API.V1.Catalogs.Products.Request.Create.Category?
        public var imageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var homeUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            name: String,
            type: PayPalContracts.API.V1.Catalogs.Products.Request.Create.TypeValue,
            id: String? = nil,
            description: String? = nil,
            category: PayPalContracts.API.V1.Catalogs.Products.Request.Create.Category? = nil,
            imageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            homeUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.name = name
            self.type = type
            self.id = id
            self.description = description
            self.category = category
            self.imageUrl = imageUrl
            self.homeUrl = homeUrl
        }
    }
}

extension PayPalContracts.API.V1.Catalogs.Products.Request.CreateHeaders {
    public static var names: [String] { ["Prefer", "PayPal-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(prefer: values.prefer, payPalRequestId: values.payPalRequestId)
    }

    public var values: Values { .init(prefer: prefer, payPalRequestId: payPalRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension PayPalContracts.API.V1.Catalogs.Products.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Prefer")
        public var prefer: String?
        @Named("PayPal-Request-Id")
        public var payPalRequestId: String?

        public init(prefer: String? = nil, payPalRequestId: String? = nil) {
            self.prefer = prefer
            self.payPalRequestId = payPalRequestId
        }
    }
}

extension PayPalContracts.API.V1.Catalogs.Products.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PHYSICAL": .physical
            case "DIGITAL": .digital
            case "SERVICE": .service
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .physical: "PHYSICAL"
        case .digital: "DIGITAL"
        case .service: "SERVICE"
        case .other(let value): value
        }
    }
}

extension PayPalContracts.API.V1.Catalogs.Products.Request.Create.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AC_REFRIGERATION_REPAIR": .acRefrigerationRepair
            case "ACADEMIC_SOFTWARE": .academicSoftware
            case "ACCESSORIES": .accessories
            case "ACCOUNTING": .accounting
            case "ADULT": .adult
            case "ADVERTISING": .advertising
            case "AFFILIATED_AUTO_RENTAL": .affiliatedAutoRental
            case "AGENCIES": .agencies
            case "AGGREGATORS": .aggregators
            case "AGRICULTURAL_COOPERATIVE_FOR_MAIL_ORDER": .agriculturalCooperativeForMailOrder
            case "AIR_CARRIERS_AIRLINES": .airCarriersAirlines
            case "AIRLINES": .airlines
            case "AIRPORTS_FLYING_FIELDS": .airportsFlyingFields
            case "ALCOHOLIC_BEVERAGES": .alcoholicBeverages
            case "AMUSEMENT_PARKS_CARNIVALS": .amusementParksCarnivals
            case "ANIMATION": .animation
            case "ANTIQUES": .antiques
            case "APPLIANCES": .appliances
            case "AQUARIAMS_SEAQUARIUMS_DOLPHINARIUMS": .aquariamsSeaquariumsDolphinariums
            case "ARCHITECTURAL_ENGINEERING_AND_SURVEYING_SERVICES": .architecturalEngineeringAndSurveyingServices
            case "ART_AND_CRAFT_SUPPLIES": .artAndCraftSupplies
            case "ART_DEALERS_AND_GALLERIES": .artDealersAndGalleries
            case "ARTIFACTS_GRAVE_RELATED_AND_NATIVE_AMERICAN_CRAFTS": .artifactsGraveRelatedAndNativeAmericanCrafts
            case "ARTS_AND_CRAFTS": .artsAndCrafts
            case "ARTS_CRAFTS_AND_COLLECTIBLES": .artsCraftsAndCollectibles
            case "AUDIO_BOOKS": .audioBooks
            case "AUTO_ASSOCIATIONS_CLUBS": .autoAssociationsClubs
            case "AUTO_DEALER_USED_ONLY": .autoDealerUsedOnly
            case "AUTO_RENTALS": .autoRentals
            case "AUTO_SERVICE": .autoService
            case "AUTOMATED_FUEL_DISPENSERS": .automatedFuelDispensers
            case "AUTOMOBILE_ASSOCIATIONS": .automobileAssociations
            case "AUTOMOTIVE": .automotive
            case "AUTOMOTIVE_REPAIR_SHOPS_NON_DEALER": .automotiveRepairShopsNonDealer
            case "AUTOMOTIVE_TOP_AND_BODY_SHOPS": .automotiveTopAndBodyShops
            case "AVIATION": .aviation
            case "BABIES_CLOTHING_AND_SUPPLIES": .babiesClothingAndSupplies
            case "BABY": .baby
            case "BANDS_ORCHESTRAS_ENTERTAINERS": .bandsOrchestrasEntertainers
            case "BARBIES": .barbies
            case "BATH_AND_BODY": .bathAndBody
            case "BATTERIES": .batteries
            case "BEAN_BABIES": .beanBabies
            case "BEAUTY": .beauty
            case "BEAUTY_AND_FRAGRANCES": .beautyAndFragrances
            case "BED_AND_BATH": .bedAndBath
            case "BICYCLE_SHOPS_SALES_AND_SERVICE": .bicycleShopsSalesAndService
            case "BICYCLES_AND_ACCESSORIES": .bicyclesAndAccessories
            case "BILLIARD_POOL_ESTABLISHMENTS": .billiardPoolEstablishments
            case "BOAT_DEALERS": .boatDealers
            case "BOAT_RENTALS_AND_LEASING": .boatRentalsAndLeasing
            case "BOATING_SAILING_AND_ACCESSORIES": .boatingSailingAndAccessories
            case "BOOKS": .books
            case "BOOKS_AND_MAGAZINES": .booksAndMagazines
            case "BOOKS_MANUSCRIPTS": .booksManuscripts
            case "BOOKS_PERIODICALS_AND_NEWSPAPERS": .booksPeriodicalsAndNewspapers
            case "BOWLING_ALLEYS": .bowlingAlleys
            case "BULLETIN_BOARD": .bulletinBoard
            case "BUS_LINE": .busLine
            case "BUS_LINES_CHARTERS_TOUR_BUSES": .busLinesChartersTourBuses
            case "BUSINESS": .business
            case "BUSINESS_AND_SECRETARIAL_SCHOOLS": .businessAndSecretarialSchools
            case "BUYING_AND_SHOPPING_SERVICES_AND_CLUBS": .buyingAndShoppingServicesAndClubs
            case "CABLE_SATELLITE_AND_OTHER_PAY_TELEVISION_AND_RADIO_SERVICES": .cableSatelliteAndOtherPayTelevisionAndRadioServices
            case "CABLE_SATELLITE_AND_OTHER_PAY_TV_AND_RADIO": .cableSatelliteAndOtherPayTvAndRadio
            case "CAMERA_AND_PHOTOGRAPHIC_SUPPLIES": .cameraAndPhotographicSupplies
            case "CAMERAS": .cameras
            case "CAMERAS_AND_PHOTOGRAPHY": .camerasAndPhotography
            case "CAMPER_RECREATIONAL_AND_UTILITY_TRAILER_DEALERS": .camperRecreationalAndUtilityTrailerDealers
            case "CAMPING_AND_OUTDOORS": .campingAndOutdoors
            case "CAMPING_AND_SURVIVAL": .campingAndSurvival
            case "CAR_AND_TRUCK_DEALERS": .carAndTruckDealers
            case "CAR_AND_TRUCK_DEALERS_USED_ONLY": .carAndTruckDealersUsedOnly
            case "CAR_AUDIO_AND_ELECTRONICS": .carAudioAndElectronics
            case "CAR_RENTAL_AGENCY": .carRentalAgency
            case "CATALOG_MERCHANT": .catalogMerchant
            case "CATALOG_RETAIL_MERCHANT": .catalogRetailMerchant
            case "CATERING_SERVICES": .cateringServices
            case "CHARITY": .charity
            case "CHECK_CASHIER": .checkCashier
            case "CHILD_CARE_SERVICES": .childCareServices
            case "CHILDREN_BOOKS": .childrenBooks
            case "CHIROPODISTS_PODIATRISTS": .chiropodistsPodiatrists
            case "CHIROPRACTORS": .chiropractors
            case "CIGAR_STORES_AND_STANDS": .cigarStoresAndStands
            case "CIVIC_SOCIAL_FRATERNAL_ASSOCIATIONS": .civicSocialFraternalAssociations
            case "CIVIL_SOCIAL_FRAT_ASSOCIATIONS": .civilSocialFratAssociations
            case "CLOTHING": .clothing
            case "CLOTHING_ACCESSORIES_AND_SHOES": .clothingAccessoriesAndShoes
            case "CLOTHING_RENTAL": .clothingRental
            case "COFFEE_AND_TEA": .coffeeAndTea
            case "COIN_OPERATED_BANKS_AND_CASINOS": .coinOperatedBanksAndCasinos
            case "COLLECTIBLES": .collectibles
            case "COLLECTION_AGENCY": .collectionAgency
            case "COLLEGES_AND_UNIVERSITIES": .collegesAndUniversities
            case "COMMERCIAL_EQUIPMENT": .commercialEquipment
            case "COMMERCIAL_FOOTWEAR": .commercialFootwear
            case "COMMERCIAL_PHOTOGRAPHY": .commercialPhotography
            case "COMMERCIAL_PHOTOGRAPHY_ART_AND_GRAPHICS": .commercialPhotographyArtAndGraphics
            case "COMMERCIAL_SPORTS_PROFESSIONA": .commercialSportsProfessiona
            case "COMMODITIES_AND_FUTURES_EXCHANGE": .commoditiesAndFuturesExchange
            case "COMPUTER_AND_DATA_PROCESSING_SERVICES": .computerAndDataProcessingServices
            case "COMPUTER_HARDWARE_AND_SOFTWARE": .computerHardwareAndSoftware
            case "COMPUTER_MAINTENANCE_REPAIR_AND_SERVICES_NOT_ELSEWHERE_CLAS": .computerMaintenanceRepairAndServicesNotElsewhereClas
            case "CONSTRUCTION": .construction
            case "CONSTRUCTION_MATERIALS_NOT_ELSEWHERE_CLASSIFIED": .constructionMaterialsNotElsewhereClassified
            case "CONSULTING_SERVICES": .consultingServices
            case "CONSUMER_CREDIT_REPORTING_AGENCIES": .consumerCreditReportingAgencies
            case "CONVALESCENT_HOMES": .convalescentHomes
            case "COSMETIC_STORES": .cosmeticStores
            case "COUNSELING_SERVICES_DEBT_MARRIAGE_PERSONAL": .counselingServicesDebtMarriagePersonal
            case "COUNTERFEIT_CURRENCY_AND_STAMPS": .counterfeitCurrencyAndStamps
            case "COUNTERFEIT_ITEMS": .counterfeitItems
            case "COUNTRY_CLUBS": .countryClubs
            case "COURIER_SERVICES": .courierServices
            case "COURIER_SERVICES_AIR_AND_GROUND_AND_FREIGHT_FORWARDERS": .courierServicesAirAndGroundAndFreightForwarders
            case "COURT_COSTS_ALIMNY_CHILD_SUPT": .courtCostsAlimnyChildSupt
            case "COURT_COSTS_INCLUDING_ALIMONY_AND_CHILD_SUPPORT_COURTS_OF_LAW": .courtCostsIncludingAlimonyAndChildSupportCourtsOfLaw
            case "CREDIT_CARDS": .creditCards
            case "CREDIT_UNION": .creditUnion
            case "CULTURE_AND_RELIGION": .cultureAndReligion
            case "DAIRY_PRODUCTS_STORES": .dairyProductsStores
            case "DANCE_HALLS_STUDIOS_AND_SCHOOLS": .danceHallsStudiosAndSchools
            case "DECORATIVE": .decorative
            case "DENTAL": .dental
            case "DENTISTS_AND_ORTHODONTISTS": .dentistsAndOrthodontists
            case "DEPARTMENT_STORES": .departmentStores
            case "DESKTOP_PCS": .desktopPcs
            case "DEVICES": .devices
            case "DIECAST_TOYS_VEHICLES": .diecastToysVehicles
            case "DIGITAL_GAMES": .digitalGames
            case "DIGITAL_MEDIA_BOOKS_MOVIES_MUSIC": .digitalMediaBooksMoviesMusic
            case "DIRECT_MARKETING": .directMarketing
            case "DIRECT_MARKETING_CATALOG_MERCHANT": .directMarketingCatalogMerchant
            case "DIRECT_MARKETING_INBOUND_TELE": .directMarketingInboundTele
            case "DIRECT_MARKETING_OUTBOUND_TELE": .directMarketingOutboundTele
            case "DIRECT_MARKETING_SUBSCRIPTION": .directMarketingSubscription
            case "DISCOUNT_STORES": .discountStores
            case "DOOR_TO_DOOR_SALES": .doorToDoorSales
            case "DRAPERY_WINDOW_COVERING_AND_UPHOLSTERY": .draperyWindowCoveringAndUpholstery
            case "DRINKING_PLACES": .drinkingPlaces
            case "DRUGSTORE": .drugstore
            case "DURABLE_GOODS": .durableGoods
            case "ECOMMERCE_DEVELOPMENT": .ecommerceDevelopment
            case "ECOMMERCE_SERVICES": .ecommerceServices
            case "EDUCATIONAL_AND_TEXTBOOKS": .educationalAndTextbooks
            case "ELECTRIC_RAZOR_STORES": .electricRazorStores
            case "ELECTRICAL_AND_SMALL_APPLIANCE_REPAIR": .electricalAndSmallApplianceRepair
            case "ELECTRICAL_CONTRACTORS": .electricalContractors
            case "ELECTRICAL_PARTS_AND_EQUIPMENT": .electricalPartsAndEquipment
            case "ELECTRONIC_CASH": .electronicCash
            case "ELEMENTARY_AND_SECONDARY_SCHOOLS": .elementaryAndSecondarySchools
            case "EMPLOYMENT": .employment
            case "ENTERTAINERS": .entertainers
            case "ENTERTAINMENT_AND_MEDIA": .entertainmentAndMedia
            case "EQUIP_TOOL_FURNITURE_AND_APPLIANCE_RENTAL_AND_LEASING": .equipToolFurnitureAndApplianceRentalAndLeasing
            case "ESCROW": .escrow
            case "EVENT_AND_WEDDING_PLANNING": .eventAndWeddingPlanning
            case "EXERCISE_AND_FITNESS": .exerciseAndFitness
            case "EXERCISE_EQUIPMENT": .exerciseEquipment
            case "EXTERMINATING_AND_DISINFECTING_SERVICES": .exterminatingAndDisinfectingServices
            case "FABRICS_AND_SEWING": .fabricsAndSewing
            case "FAMILY_CLOTHING_STORES": .familyClothingStores
            case "FASHION_JEWELRY": .fashionJewelry
            case "FAST_FOOD_RESTAURANTS": .fastFoodRestaurants
            case "FICTION_AND_NONFICTION": .fictionAndNonfiction
            case "FINANCE_COMPANY": .financeCompany
            case "FINANCIAL_AND_INVESTMENT_ADVICE": .financialAndInvestmentAdvice
            case "FINANCIAL_INSTITUTIONS_MERCHANDISE_AND_SERVICES": .financialInstitutionsMerchandiseAndServices
            case "FIREARM_ACCESSORIES": .firearmAccessories
            case "FIREARMS_WEAPONS_AND_KNIVES": .firearmsWeaponsAndKnives
            case "FIREPLACE_AND_FIREPLACE_SCREENS": .fireplaceAndFireplaceScreens
            case "FIREWORKS": .fireworks
            case "FISHING": .fishing
            case "FLORISTS": .florists
            case "FLOWERS": .flowers
            case "FOOD_DRINK_AND_NUTRITION": .foodDrinkAndNutrition
            case "FOOD_PRODUCTS": .foodProducts
            case "FOOD_RETAIL_AND_SERVICE": .foodRetailAndService
            case "FRAGRANCES_AND_PERFUMES": .fragrancesAndPerfumes
            case "FREEZER_AND_LOCKER_MEAT_PROVISIONERS": .freezerAndLockerMeatProvisioners
            case "FUEL_DEALERS_FUEL_OIL_WOOD_AND_COAL": .fuelDealersFuelOilWoodAndCoal
            case "FUEL_DEALERS_NON_AUTOMOTIVE": .fuelDealersNonAutomotive
            case "FUNERAL_SERVICES_AND_CREMATORIES": .funeralServicesAndCrematories
            case "FURNISHING_AND_DECORATING": .furnishingAndDecorating
            case "FURNITURE": .furniture
            case "FURRIERS_AND_FUR_SHOPS": .furriersAndFurShops
            case "GADGETS_AND_OTHER_ELECTRONICS": .gadgetsAndOtherElectronics
            case "GAMBLING": .gambling
            case "GAME_SOFTWARE": .gameSoftware
            case "GAMES": .games
            case "GARDEN_SUPPLIES": .gardenSupplies
            case "GENERAL": .general
            case "GENERAL_CONTRACTORS": .generalContractors
            case "GENERAL_GOVERNMENT": .generalGovernment
            case "GENERAL_SOFTWARE": .generalSoftware
            case "GENERAL_TELECOM": .generalTelecom
            case "GIFTS_AND_FLOWERS": .giftsAndFlowers
            case "GLASS_PAINT_AND_WALLPAPER_STORES": .glassPaintAndWallpaperStores
            case "GLASSWARE_CRYSTAL_STORES": .glasswareCrystalStores
            case "GOVERNMENT": .government
            case "GOVERNMENT_IDS_AND_LICENSES": .governmentIdsAndLicenses
            case "GOVERNMENT_LICENSED_ON_LINE_CASINOS_ON_LINE_GAMBLING": .governmentLicensedOnLineCasinosOnLineGambling
            case "GOVERNMENT_OWNED_LOTTERIES": .governmentOwnedLotteries
            case "GOVERNMENT_SERVICES": .governmentServices
            case "GRAPHIC_AND_COMMERCIAL_DESIGN": .graphicAndCommercialDesign
            case "GREETING_CARDS": .greetingCards
            case "GROCERY_STORES_AND_SUPERMARKETS": .groceryStoresAndSupermarkets
            case "HARDWARE_AND_TOOLS": .hardwareAndTools
            case "HARDWARE_EQUIPMENT_AND_SUPPLIES": .hardwareEquipmentAndSupplies
            case "HAZARDOUS_RESTRICTED_AND_PERISHABLE_ITEMS": .hazardousRestrictedAndPerishableItems
            case "HEALTH_AND_BEAUTY_SPAS": .healthAndBeautySpas
            case "HEALTH_AND_NUTRITION": .healthAndNutrition
            case "HEALTH_AND_PERSONAL_CARE": .healthAndPersonalCare
            case "HEARING_AIDS_SALES_AND_SUPPLIES": .hearingAidsSalesAndSupplies
            case "HEATING_PLUMBING_AC": .heatingPlumbingAc
            case "HIGH_RISK_MERCHANT": .highRiskMerchant
            case "HIRING_SERVICES": .hiringServices
            case "HOBBIES_TOYS_AND_GAMES": .hobbiesToysAndGames
            case "HOME_AND_GARDEN": .homeAndGarden
            case "HOME_AUDIO": .homeAudio
            case "HOME_DECOR": .homeDecor
            case "HOME_ELECTRONICS": .homeElectronics
            case "HOSPITALS": .hospitals
            case "HOTELS_MOTELS_INNS_RESORTS": .hotelsMotelsInnsResorts
            case "HOUSEWARES": .housewares
            case "HUMAN_PARTS_AND_REMAINS": .humanPartsAndRemains
            case "HUMOROUS_GIFTS_AND_NOVELTIES": .humorousGiftsAndNovelties
            case "HUNTING": .hunting
            case "IDS_LICENSES_AND_PASSPORTS": .idsLicensesAndPassports
            case "ILLEGAL_DRUGS_AND_PARAPHERNALIA": .illegalDrugsAndParaphernalia
            case "INDUSTRIAL": .industrial
            case "INDUSTRIAL_AND_MANUFACTURING_SUPPLIES": .industrialAndManufacturingSupplies
            case "INSURANCE_AUTO_AND_HOME": .insuranceAutoAndHome
            case "INSURANCE_DIRECT": .insuranceDirect
            case "INSURANCE_LIFE_AND_ANNUITY": .insuranceLifeAndAnnuity
            case "INSURANCE_SALES_UNDERWRITING": .insuranceSalesUnderwriting
            case "INSURANCE_UNDERWRITING_PREMIUMS": .insuranceUnderwritingPremiums
            case "INTERNET_AND_NETWORK_SERVICES": .internetAndNetworkServices
            case "INTRA_COMPANY_PURCHASES": .intraCompanyPurchases
            case "LABORATORIES_DENTAL_MEDICAL": .laboratoriesDentalMedical
            case "LANDSCAPING": .landscaping
            case "LANDSCAPING_AND_HORTICULTURAL_SERVICES": .landscapingAndHorticulturalServices
            case "LAUNDRY_CLEANING_SERVICES": .laundryCleaningServices
            case "LEGAL": .legal
            case "LEGAL_SERVICES_AND_ATTORNEYS": .legalServicesAndAttorneys
            case "LOCAL_DELIVERY_SERVICE": .localDeliveryService
            case "LOCKSMITH": .locksmith
            case "LODGING_AND_ACCOMMODATIONS": .lodgingAndAccommodations
            case "LOTTERY_AND_CONTESTS": .lotteryAndContests
            case "LUGGAGE_AND_LEATHER_GOODS": .luggageAndLeatherGoods
            case "LUMBER_AND_BUILDING_MATERIALS": .lumberAndBuildingMaterials
            case "MAGAZINES": .magazines
            case "MAINTENANCE_AND_REPAIR_SERVICES": .maintenanceAndRepairServices
            case "MAKEUP_AND_COSMETICS": .makeupAndCosmetics
            case "MANUAL_CASH_DISBURSEMENTS": .manualCashDisbursements
            case "MASSAGE_PARLORS": .massageParlors
            case "MEDICAL": .medical
            case "MEDICAL_AND_PHARMACEUTICAL": .medicalAndPharmaceutical
            case "MEDICAL_CARE": .medicalCare
            case "MEDICAL_EQUIPMENT_AND_SUPPLIES": .medicalEquipmentAndSupplies
            case "MEDICAL_SERVICES": .medicalServices
            case "MEETING_PLANNERS": .meetingPlanners
            case "MEMBERSHIP_CLUBS_AND_ORGANIZATIONS": .membershipClubsAndOrganizations
            case "MEMBERSHIP_COUNTRY_CLUBS_GOLF": .membershipCountryClubsGolf
            case "MEMORABILIA": .memorabilia
            case "MEN_AND_BOY_CLOTHING_AND_ACCESSORY_STORES": .menAndBoyClothingAndAccessoryStores
            case "MEN_CLOTHING": .menClothing
            case "MERCHANDISE": .merchandise
            case "METAPHYSICAL": .metaphysical
            case "MILITARIA": .militaria
            case "MILITARY_AND_CIVIL_SERVICE_UNIFORMS": .militaryAndCivilServiceUniforms
            case "MISC._AUTOMOTIVE_AIRCRAFT_AND_FARM_EQUIPMENT_DEALERS": .miscAutomotiveAircraftAndFarmEquipmentDealers
            case "MISC._GENERAL_MERCHANDISE": .miscGeneralMerchandise
            case "MISCELLANEOUS_GENERAL_SERVICES": .miscellaneousGeneralServices
            case "MISCELLANEOUS_REPAIR_SHOPS_AND_RELATED_SERVICES": .miscellaneousRepairShopsAndRelatedServices
            case "MODEL_KITS": .modelKits
            case "MONEY_TRANSFER_MEMBER_FINANCIAL_INSTITUTION": .moneyTransferMemberFinancialInstitution
            case "MONEY_TRANSFER_MERCHANT": .moneyTransferMerchant
            case "MOTION_PICTURE_THEATERS": .motionPictureTheaters
            case "MOTOR_FREIGHT_CARRIERS_AND_TRUCKING": .motorFreightCarriersAndTrucking
            case "MOTOR_HOME_AND_RECREATIONAL_VEHICLE_RENTAL": .motorHomeAndRecreationalVehicleRental
            case "MOTOR_HOMES_DEALERS": .motorHomesDealers
            case "MOTOR_VEHICLE_SUPPLIES_AND_NEW_PARTS": .motorVehicleSuppliesAndNewParts
            case "MOTORCYCLE_DEALERS": .motorcycleDealers
            case "MOTORCYCLES": .motorcycles
            case "MOVIE": .movie
            case "MOVIE_TICKETS": .movieTickets
            case "MOVING_AND_STORAGE": .movingAndStorage
            case "MULTI_LEVEL_MARKETING": .multiLevelMarketing
            case "MUSIC_CDS_CASSETTES_AND_ALBUMS": .musicCdsCassettesAndAlbums
            case "MUSIC_STORE_INSTRUMENTS_AND_SHEET_MUSIC": .musicStoreInstrumentsAndSheetMusic
            case "NETWORKING": .networking
            case "NEW_AGE": .newAge
            case "NEW_PARTS_AND_SUPPLIES_MOTOR_VEHICLE": .newPartsAndSuppliesMotorVehicle
            case "NEWS_DEALERS_AND_NEWSTANDS": .newsDealersAndNewstands
            case "NON_DURABLE_GOODS": .nonDurableGoods
            case "NON_FICTION": .nonFiction
            case "NON_PROFIT_POLITICAL_AND_RELIGION": .nonProfitPoliticalAndReligion
            case "NONPROFIT": .nonprofit
            case "NOVELTIES": .novelties
            case "OEM_SOFTWARE": .oemSoftware
            case "OFFICE_SUPPLIES_AND_EQUIPMENT": .officeSuppliesAndEquipment
            case "ONLINE_DATING": .onlineDating
            case "ONLINE_GAMING": .onlineGaming
            case "ONLINE_GAMING_CURRENCY": .onlineGamingCurrency
            case "ONLINE_SERVICES": .onlineServices
            case "OOUTBOUND_TELEMARKETING_MERCH": .ooutboundTelemarketingMerch
            case "OPHTHALMOLOGISTS_OPTOMETRIST": .ophthalmologistsOptometrist
            case "OPTICIANS_AND_DISPENSING": .opticiansAndDispensing
            case "ORTHOPEDIC_GOODS_PROSTHETICS": .orthopedicGoodsProsthetics
            case "OSTEOPATHS": .osteopaths
            case "OTHER": .other
            case "PACKAGE_TOUR_OPERATORS": .packageTourOperators
            case "PAINTBALL": .paintball
            case "PAINTS_VARNISHES_AND_SUPPLIES": .paintsVarnishesAndSupplies
            case "PARKING_LOTS_AND_GARAGES": .parkingLotsAndGarages
            case "PARTS_AND_ACCESSORIES": .partsAndAccessories
            case "PAWN_SHOPS": .pawnShops
            case "PAYCHECK_LENDER_OR_CASH_ADVANCE": .paycheckLenderOrCashAdvance
            case "PERIPHERALS": .peripherals
            case "PERSONALIZED_GIFTS": .personalizedGifts
            case "PET_SHOPS_PET_FOOD_AND_SUPPLIES": .petShopsPetFoodAndSupplies
            case "PETROLEUM_AND_PETROLEUM_PRODUCTS": .petroleumAndPetroleumProducts
            case "PETS_AND_ANIMALS": .petsAndAnimals
            case "PHOTOFINISHING_LABORATORIES_PHOTO_DEVELOPING": .photofinishingLaboratoriesPhotoDeveloping
            case "PHOTOGRAPHIC_STUDIOS_PORTRAITS": .photographicStudiosPortraits
            case "PHOTOGRAPHY": .photography
            case "PHYSICAL_GOOD": .physicalGood
            case "PICTURE_VIDEO_PRODUCTION": .pictureVideoProduction
            case "PIECE_GOODS_NOTIONS_AND_OTHER_DRY_GOODS": .pieceGoodsNotionsAndOtherDryGoods
            case "PLANTS_AND_SEEDS": .plantsAndSeeds
            case "PLUMBING_AND_HEATING_EQUIPMENTS_AND_SUPPLIES": .plumbingAndHeatingEquipmentsAndSupplies
            case "POLICE_RELATED_ITEMS": .policeRelatedItems
            case "POLITICAL_ORGANIZATIONS": .politicalOrganizations
            case "POSTAL_SERVICES_GOVERNMENT_ONLY": .postalServicesGovernmentOnly
            case "POSTERS": .posters
            case "PREPAID_AND_STORED_VALUE_CARDS": .prepaidAndStoredValueCards
            case "PRESCRIPTION_DRUGS": .prescriptionDrugs
            case "PROMOTIONAL_ITEMS": .promotionalItems
            case "PUBLIC_WAREHOUSING_AND_STORAGE": .publicWarehousingAndStorage
            case "PUBLISHING_AND_PRINTING": .publishingAndPrinting
            case "PUBLISHING_SERVICES": .publishingServices
            case "RADAR_DECTORS": .radarDectors
            case "RADIO_TELEVISION_AND_STEREO_REPAIR": .radioTelevisionAndStereoRepair
            case "REAL_ESTATE": .realEstate
            case "REAL_ESTATE_AGENT": .realEstateAgent
            case "REAL_ESTATE_AGENTS_AND_MANAGERS_RENTALS": .realEstateAgentsAndManagersRentals
            case "RELIGION_AND_SPIRITUALITY_FOR_PROFIT": .religionAndSpiritualityForProfit
            case "RELIGIOUS": .religious
            case "RELIGIOUS_ORGANIZATIONS": .religiousOrganizations
            case "REMITTANCE": .remittance
            case "RENTAL_PROPERTY_MANAGEMENT": .rentalPropertyManagement
            case "RESIDENTIAL": .residential
            case "RETAIL": .retail
            case "RETAIL_FINE_JEWELRY_AND_WATCHES": .retailFineJewelryAndWatches
            case "REUPHOLSTERY_AND_FURNITURE_REPAIR": .reupholsteryAndFurnitureRepair
            case "RINGS": .rings
            case "ROOFING_SIDING_SHEET_METAL": .roofingSidingSheetMetal
            case "RUGS_AND_CARPETS": .rugsAndCarpets
            case "SCHOOLS_AND_COLLEGES": .schoolsAndColleges
            case "SCIENCE_FICTION": .scienceFiction
            case "SCRAPBOOKING": .scrapbooking
            case "SCULPTURES": .sculptures
            case "SECURITIES_BROKERS_AND_DEALERS": .securitiesBrokersAndDealers
            case "SECURITY_AND_SURVEILLANCE": .securityAndSurveillance
            case "SECURITY_AND_SURVEILLANCE_EQUIPMENT": .securityAndSurveillanceEquipment
            case "SECURITY_BROKERS_AND_DEALERS": .securityBrokersAndDealers
            case "SEMINARS": .seminars
            case "SERVICE_STATIONS": .serviceStations
            case "SERVICES": .services
            case "SEWING_NEEDLEWORK_FABRIC_AND_PIECE_GOODS_STORES": .sewingNeedleworkFabricAndPieceGoodsStores
            case "SHIPPING_AND_PACKING": .shippingAndPacking
            case "SHOE_REPAIR_HAT_CLEANING": .shoeRepairHatCleaning
            case "SHOE_STORES": .shoeStores
            case "SHOES": .shoes
            case "SNOWMOBILE_DEALERS": .snowmobileDealers
            case "SOFTWARE": .software
            case "SPECIALTY_AND_MISC._FOOD_STORES": .specialtyAndMiscFoodStores
            case "SPECIALTY_CLEANING_POLISHING_AND_SANITATION_PREPARATIONS": .specialtyCleaningPolishingAndSanitationPreparations
            case "SPECIALTY_OR_RARE_PETS": .specialtyOrRarePets
            case "SPORT_GAMES_AND_TOYS": .sportGamesAndToys
            case "SPORTING_AND_RECREATIONAL_CAMPS": .sportingAndRecreationalCamps
            case "SPORTING_GOODS": .sportingGoods
            case "SPORTS_AND_OUTDOORS": .sportsAndOutdoors
            case "SPORTS_AND_RECREATION": .sportsAndRecreation
            case "STAMP_AND_COIN": .stampAndCoin
            case "STATIONARY_PRINTING_AND_WRITING_PAPER": .stationaryPrintingAndWritingPaper
            case "STENOGRAPHIC_AND_SECRETARIAL_SUPPORT_SERVICES": .stenographicAndSecretarialSupportServices
            case "STOCKS_BONDS_SECURITIES_AND_RELATED_CERTIFICATES": .stocksBondsSecuritiesAndRelatedCertificates
            case "STORED_VALUE_CARDS": .storedValueCards
            case "SUPPLIES": .supplies
            case "SUPPLIES_AND_TOYS": .suppliesAndToys
            case "SURVEILLANCE_EQUIPMENT": .surveillanceEquipment
            case "SWIMMING_POOLS_AND_SPAS": .swimmingPoolsAndSpas
            case "SWIMMING_POOLS_SALES_SUPPLIES_SERVICES": .swimmingPoolsSalesSuppliesServices
            case "TAILORS_AND_ALTERATIONS": .tailorsAndAlterations
            case "TAX_PAYMENTS": .taxPayments
            case "TAX_PAYMENTS_GOVERNMENT_AGENCIES": .taxPaymentsGovernmentAgencies
            case "TAXICABS_AND_LIMOUSINES": .taxicabsAndLimousines
            case "TELECOMMUNICATION_SERVICES": .telecommunicationServices
            case "TELEPHONE_CARDS": .telephoneCards
            case "TELEPHONE_EQUIPMENT": .telephoneEquipment
            case "TELEPHONE_SERVICES": .telephoneServices
            case "THEATER": .theater
            case "TIRE_RETREADING_AND_REPAIR": .tireRetreadingAndRepair
            case "TOLL_OR_BRIDGE_FEES": .tollOrBridgeFees
            case "TOOLS_AND_EQUIPMENT": .toolsAndEquipment
            case "TOURIST_ATTRACTIONS_AND_EXHIBITS": .touristAttractionsAndExhibits
            case "TOWING_SERVICE": .towingService
            case "TOYS_AND_GAMES": .toysAndGames
            case "TRADE_AND_VOCATIONAL_SCHOOLS": .tradeAndVocationalSchools
            case "TRADEMARK_INFRINGEMENT": .trademarkInfringement
            case "TRAILER_PARKS_AND_CAMPGROUNDS": .trailerParksAndCampgrounds
            case "TRAINING_SERVICES": .trainingServices
            case "TRANSPORTATION_SERVICES": .transportationServices
            case "TRAVEL": .travel
            case "TRUCK_AND_UTILITY_TRAILER_RENTALS": .truckAndUtilityTrailerRentals
            case "TRUCK_STOP": .truckStop
            case "TYPESETTING_PLATE_MAKING_AND_RELATED_SERVICES": .typesettingPlateMakingAndRelatedServices
            case "USED_MERCHANDISE_AND_SECONDHAND_STORES": .usedMerchandiseAndSecondhandStores
            case "USED_PARTS_MOTOR_VEHICLE": .usedPartsMotorVehicle
            case "UTILITIES": .utilities
            case "UTILITIES_ELECTRIC_GAS_WATER_SANITARY": .utilitiesElectricGasWaterSanitary
            case "VARIETY_STORES": .varietyStores
            case "VEHICLE_SALES": .vehicleSales
            case "VEHICLE_SERVICE_AND_ACCESSORIES": .vehicleServiceAndAccessories
            case "VIDEO_EQUIPMENT": .videoEquipment
            case "VIDEO_GAME_ARCADES_ESTABLISH": .videoGameArcadesEstablish
            case "VIDEO_GAMES_AND_SYSTEMS": .videoGamesAndSystems
            case "VIDEO_TAPE_RENTAL_STORES": .videoTapeRentalStores
            case "VINTAGE_AND_COLLECTIBLE_VEHICLES": .vintageAndCollectibleVehicles
            case "VINTAGE_AND_COLLECTIBLES": .vintageAndCollectibles
            case "VITAMINS_AND_SUPPLEMENTS": .vitaminsAndSupplements
            case "VOCATIONAL_AND_TRADE_SCHOOLS": .vocationalAndTradeSchools
            case "WATCH_CLOCK_AND_JEWELRY_REPAIR": .watchClockAndJewelryRepair
            case "WEB_HOSTING_AND_DESIGN": .webHostingAndDesign
            case "WELDING_REPAIR": .weldingRepair
            case "WHOLESALE_CLUBS": .wholesaleClubs
            case "WHOLESALE_FLORIST_SUPPLIERS": .wholesaleFloristSuppliers
            case "WHOLESALE_PRESCRIPTION_DRUGS": .wholesalePrescriptionDrugs
            case "WILDLIFE_PRODUCTS": .wildlifeProducts
            case "WIRE_TRANSFER": .wireTransfer
            case "WIRE_TRANSFER_AND_MONEY_ORDER": .wireTransferAndMoneyOrder
            case "WOMEN_ACCESSORY_SPECIALITY": .womenAccessorySpeciality
            case "WOMEN_CLOTHING": .womenClothing
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .acRefrigerationRepair: "AC_REFRIGERATION_REPAIR"
        case .academicSoftware: "ACADEMIC_SOFTWARE"
        case .accessories: "ACCESSORIES"
        case .accounting: "ACCOUNTING"
        case .adult: "ADULT"
        case .advertising: "ADVERTISING"
        case .affiliatedAutoRental: "AFFILIATED_AUTO_RENTAL"
        case .agencies: "AGENCIES"
        case .aggregators: "AGGREGATORS"
        case .agriculturalCooperativeForMailOrder: "AGRICULTURAL_COOPERATIVE_FOR_MAIL_ORDER"
        case .airCarriersAirlines: "AIR_CARRIERS_AIRLINES"
        case .airlines: "AIRLINES"
        case .airportsFlyingFields: "AIRPORTS_FLYING_FIELDS"
        case .alcoholicBeverages: "ALCOHOLIC_BEVERAGES"
        case .amusementParksCarnivals: "AMUSEMENT_PARKS_CARNIVALS"
        case .animation: "ANIMATION"
        case .antiques: "ANTIQUES"
        case .appliances: "APPLIANCES"
        case .aquariamsSeaquariumsDolphinariums: "AQUARIAMS_SEAQUARIUMS_DOLPHINARIUMS"
        case .architecturalEngineeringAndSurveyingServices: "ARCHITECTURAL_ENGINEERING_AND_SURVEYING_SERVICES"
        case .artAndCraftSupplies: "ART_AND_CRAFT_SUPPLIES"
        case .artDealersAndGalleries: "ART_DEALERS_AND_GALLERIES"
        case .artifactsGraveRelatedAndNativeAmericanCrafts: "ARTIFACTS_GRAVE_RELATED_AND_NATIVE_AMERICAN_CRAFTS"
        case .artsAndCrafts: "ARTS_AND_CRAFTS"
        case .artsCraftsAndCollectibles: "ARTS_CRAFTS_AND_COLLECTIBLES"
        case .audioBooks: "AUDIO_BOOKS"
        case .autoAssociationsClubs: "AUTO_ASSOCIATIONS_CLUBS"
        case .autoDealerUsedOnly: "AUTO_DEALER_USED_ONLY"
        case .autoRentals: "AUTO_RENTALS"
        case .autoService: "AUTO_SERVICE"
        case .automatedFuelDispensers: "AUTOMATED_FUEL_DISPENSERS"
        case .automobileAssociations: "AUTOMOBILE_ASSOCIATIONS"
        case .automotive: "AUTOMOTIVE"
        case .automotiveRepairShopsNonDealer: "AUTOMOTIVE_REPAIR_SHOPS_NON_DEALER"
        case .automotiveTopAndBodyShops: "AUTOMOTIVE_TOP_AND_BODY_SHOPS"
        case .aviation: "AVIATION"
        case .babiesClothingAndSupplies: "BABIES_CLOTHING_AND_SUPPLIES"
        case .baby: "BABY"
        case .bandsOrchestrasEntertainers: "BANDS_ORCHESTRAS_ENTERTAINERS"
        case .barbies: "BARBIES"
        case .bathAndBody: "BATH_AND_BODY"
        case .batteries: "BATTERIES"
        case .beanBabies: "BEAN_BABIES"
        case .beauty: "BEAUTY"
        case .beautyAndFragrances: "BEAUTY_AND_FRAGRANCES"
        case .bedAndBath: "BED_AND_BATH"
        case .bicycleShopsSalesAndService: "BICYCLE_SHOPS_SALES_AND_SERVICE"
        case .bicyclesAndAccessories: "BICYCLES_AND_ACCESSORIES"
        case .billiardPoolEstablishments: "BILLIARD_POOL_ESTABLISHMENTS"
        case .boatDealers: "BOAT_DEALERS"
        case .boatRentalsAndLeasing: "BOAT_RENTALS_AND_LEASING"
        case .boatingSailingAndAccessories: "BOATING_SAILING_AND_ACCESSORIES"
        case .books: "BOOKS"
        case .booksAndMagazines: "BOOKS_AND_MAGAZINES"
        case .booksManuscripts: "BOOKS_MANUSCRIPTS"
        case .booksPeriodicalsAndNewspapers: "BOOKS_PERIODICALS_AND_NEWSPAPERS"
        case .bowlingAlleys: "BOWLING_ALLEYS"
        case .bulletinBoard: "BULLETIN_BOARD"
        case .busLine: "BUS_LINE"
        case .busLinesChartersTourBuses: "BUS_LINES_CHARTERS_TOUR_BUSES"
        case .business: "BUSINESS"
        case .businessAndSecretarialSchools: "BUSINESS_AND_SECRETARIAL_SCHOOLS"
        case .buyingAndShoppingServicesAndClubs: "BUYING_AND_SHOPPING_SERVICES_AND_CLUBS"
        case .cableSatelliteAndOtherPayTelevisionAndRadioServices: "CABLE_SATELLITE_AND_OTHER_PAY_TELEVISION_AND_RADIO_SERVICES"
        case .cableSatelliteAndOtherPayTvAndRadio: "CABLE_SATELLITE_AND_OTHER_PAY_TV_AND_RADIO"
        case .cameraAndPhotographicSupplies: "CAMERA_AND_PHOTOGRAPHIC_SUPPLIES"
        case .cameras: "CAMERAS"
        case .camerasAndPhotography: "CAMERAS_AND_PHOTOGRAPHY"
        case .camperRecreationalAndUtilityTrailerDealers: "CAMPER_RECREATIONAL_AND_UTILITY_TRAILER_DEALERS"
        case .campingAndOutdoors: "CAMPING_AND_OUTDOORS"
        case .campingAndSurvival: "CAMPING_AND_SURVIVAL"
        case .carAndTruckDealers: "CAR_AND_TRUCK_DEALERS"
        case .carAndTruckDealersUsedOnly: "CAR_AND_TRUCK_DEALERS_USED_ONLY"
        case .carAudioAndElectronics: "CAR_AUDIO_AND_ELECTRONICS"
        case .carRentalAgency: "CAR_RENTAL_AGENCY"
        case .catalogMerchant: "CATALOG_MERCHANT"
        case .catalogRetailMerchant: "CATALOG_RETAIL_MERCHANT"
        case .cateringServices: "CATERING_SERVICES"
        case .charity: "CHARITY"
        case .checkCashier: "CHECK_CASHIER"
        case .childCareServices: "CHILD_CARE_SERVICES"
        case .childrenBooks: "CHILDREN_BOOKS"
        case .chiropodistsPodiatrists: "CHIROPODISTS_PODIATRISTS"
        case .chiropractors: "CHIROPRACTORS"
        case .cigarStoresAndStands: "CIGAR_STORES_AND_STANDS"
        case .civicSocialFraternalAssociations: "CIVIC_SOCIAL_FRATERNAL_ASSOCIATIONS"
        case .civilSocialFratAssociations: "CIVIL_SOCIAL_FRAT_ASSOCIATIONS"
        case .clothing: "CLOTHING"
        case .clothingAccessoriesAndShoes: "CLOTHING_ACCESSORIES_AND_SHOES"
        case .clothingRental: "CLOTHING_RENTAL"
        case .coffeeAndTea: "COFFEE_AND_TEA"
        case .coinOperatedBanksAndCasinos: "COIN_OPERATED_BANKS_AND_CASINOS"
        case .collectibles: "COLLECTIBLES"
        case .collectionAgency: "COLLECTION_AGENCY"
        case .collegesAndUniversities: "COLLEGES_AND_UNIVERSITIES"
        case .commercialEquipment: "COMMERCIAL_EQUIPMENT"
        case .commercialFootwear: "COMMERCIAL_FOOTWEAR"
        case .commercialPhotography: "COMMERCIAL_PHOTOGRAPHY"
        case .commercialPhotographyArtAndGraphics: "COMMERCIAL_PHOTOGRAPHY_ART_AND_GRAPHICS"
        case .commercialSportsProfessiona: "COMMERCIAL_SPORTS_PROFESSIONA"
        case .commoditiesAndFuturesExchange: "COMMODITIES_AND_FUTURES_EXCHANGE"
        case .computerAndDataProcessingServices: "COMPUTER_AND_DATA_PROCESSING_SERVICES"
        case .computerHardwareAndSoftware: "COMPUTER_HARDWARE_AND_SOFTWARE"
        case .computerMaintenanceRepairAndServicesNotElsewhereClas: "COMPUTER_MAINTENANCE_REPAIR_AND_SERVICES_NOT_ELSEWHERE_CLAS"
        case .construction: "CONSTRUCTION"
        case .constructionMaterialsNotElsewhereClassified: "CONSTRUCTION_MATERIALS_NOT_ELSEWHERE_CLASSIFIED"
        case .consultingServices: "CONSULTING_SERVICES"
        case .consumerCreditReportingAgencies: "CONSUMER_CREDIT_REPORTING_AGENCIES"
        case .convalescentHomes: "CONVALESCENT_HOMES"
        case .cosmeticStores: "COSMETIC_STORES"
        case .counselingServicesDebtMarriagePersonal: "COUNSELING_SERVICES_DEBT_MARRIAGE_PERSONAL"
        case .counterfeitCurrencyAndStamps: "COUNTERFEIT_CURRENCY_AND_STAMPS"
        case .counterfeitItems: "COUNTERFEIT_ITEMS"
        case .countryClubs: "COUNTRY_CLUBS"
        case .courierServices: "COURIER_SERVICES"
        case .courierServicesAirAndGroundAndFreightForwarders: "COURIER_SERVICES_AIR_AND_GROUND_AND_FREIGHT_FORWARDERS"
        case .courtCostsAlimnyChildSupt: "COURT_COSTS_ALIMNY_CHILD_SUPT"
        case .courtCostsIncludingAlimonyAndChildSupportCourtsOfLaw: "COURT_COSTS_INCLUDING_ALIMONY_AND_CHILD_SUPPORT_COURTS_OF_LAW"
        case .creditCards: "CREDIT_CARDS"
        case .creditUnion: "CREDIT_UNION"
        case .cultureAndReligion: "CULTURE_AND_RELIGION"
        case .dairyProductsStores: "DAIRY_PRODUCTS_STORES"
        case .danceHallsStudiosAndSchools: "DANCE_HALLS_STUDIOS_AND_SCHOOLS"
        case .decorative: "DECORATIVE"
        case .dental: "DENTAL"
        case .dentistsAndOrthodontists: "DENTISTS_AND_ORTHODONTISTS"
        case .departmentStores: "DEPARTMENT_STORES"
        case .desktopPcs: "DESKTOP_PCS"
        case .devices: "DEVICES"
        case .diecastToysVehicles: "DIECAST_TOYS_VEHICLES"
        case .digitalGames: "DIGITAL_GAMES"
        case .digitalMediaBooksMoviesMusic: "DIGITAL_MEDIA_BOOKS_MOVIES_MUSIC"
        case .directMarketing: "DIRECT_MARKETING"
        case .directMarketingCatalogMerchant: "DIRECT_MARKETING_CATALOG_MERCHANT"
        case .directMarketingInboundTele: "DIRECT_MARKETING_INBOUND_TELE"
        case .directMarketingOutboundTele: "DIRECT_MARKETING_OUTBOUND_TELE"
        case .directMarketingSubscription: "DIRECT_MARKETING_SUBSCRIPTION"
        case .discountStores: "DISCOUNT_STORES"
        case .doorToDoorSales: "DOOR_TO_DOOR_SALES"
        case .draperyWindowCoveringAndUpholstery: "DRAPERY_WINDOW_COVERING_AND_UPHOLSTERY"
        case .drinkingPlaces: "DRINKING_PLACES"
        case .drugstore: "DRUGSTORE"
        case .durableGoods: "DURABLE_GOODS"
        case .ecommerceDevelopment: "ECOMMERCE_DEVELOPMENT"
        case .ecommerceServices: "ECOMMERCE_SERVICES"
        case .educationalAndTextbooks: "EDUCATIONAL_AND_TEXTBOOKS"
        case .electricRazorStores: "ELECTRIC_RAZOR_STORES"
        case .electricalAndSmallApplianceRepair: "ELECTRICAL_AND_SMALL_APPLIANCE_REPAIR"
        case .electricalContractors: "ELECTRICAL_CONTRACTORS"
        case .electricalPartsAndEquipment: "ELECTRICAL_PARTS_AND_EQUIPMENT"
        case .electronicCash: "ELECTRONIC_CASH"
        case .elementaryAndSecondarySchools: "ELEMENTARY_AND_SECONDARY_SCHOOLS"
        case .employment: "EMPLOYMENT"
        case .entertainers: "ENTERTAINERS"
        case .entertainmentAndMedia: "ENTERTAINMENT_AND_MEDIA"
        case .equipToolFurnitureAndApplianceRentalAndLeasing: "EQUIP_TOOL_FURNITURE_AND_APPLIANCE_RENTAL_AND_LEASING"
        case .escrow: "ESCROW"
        case .eventAndWeddingPlanning: "EVENT_AND_WEDDING_PLANNING"
        case .exerciseAndFitness: "EXERCISE_AND_FITNESS"
        case .exerciseEquipment: "EXERCISE_EQUIPMENT"
        case .exterminatingAndDisinfectingServices: "EXTERMINATING_AND_DISINFECTING_SERVICES"
        case .fabricsAndSewing: "FABRICS_AND_SEWING"
        case .familyClothingStores: "FAMILY_CLOTHING_STORES"
        case .fashionJewelry: "FASHION_JEWELRY"
        case .fastFoodRestaurants: "FAST_FOOD_RESTAURANTS"
        case .fictionAndNonfiction: "FICTION_AND_NONFICTION"
        case .financeCompany: "FINANCE_COMPANY"
        case .financialAndInvestmentAdvice: "FINANCIAL_AND_INVESTMENT_ADVICE"
        case .financialInstitutionsMerchandiseAndServices: "FINANCIAL_INSTITUTIONS_MERCHANDISE_AND_SERVICES"
        case .firearmAccessories: "FIREARM_ACCESSORIES"
        case .firearmsWeaponsAndKnives: "FIREARMS_WEAPONS_AND_KNIVES"
        case .fireplaceAndFireplaceScreens: "FIREPLACE_AND_FIREPLACE_SCREENS"
        case .fireworks: "FIREWORKS"
        case .fishing: "FISHING"
        case .florists: "FLORISTS"
        case .flowers: "FLOWERS"
        case .foodDrinkAndNutrition: "FOOD_DRINK_AND_NUTRITION"
        case .foodProducts: "FOOD_PRODUCTS"
        case .foodRetailAndService: "FOOD_RETAIL_AND_SERVICE"
        case .fragrancesAndPerfumes: "FRAGRANCES_AND_PERFUMES"
        case .freezerAndLockerMeatProvisioners: "FREEZER_AND_LOCKER_MEAT_PROVISIONERS"
        case .fuelDealersFuelOilWoodAndCoal: "FUEL_DEALERS_FUEL_OIL_WOOD_AND_COAL"
        case .fuelDealersNonAutomotive: "FUEL_DEALERS_NON_AUTOMOTIVE"
        case .funeralServicesAndCrematories: "FUNERAL_SERVICES_AND_CREMATORIES"
        case .furnishingAndDecorating: "FURNISHING_AND_DECORATING"
        case .furniture: "FURNITURE"
        case .furriersAndFurShops: "FURRIERS_AND_FUR_SHOPS"
        case .gadgetsAndOtherElectronics: "GADGETS_AND_OTHER_ELECTRONICS"
        case .gambling: "GAMBLING"
        case .gameSoftware: "GAME_SOFTWARE"
        case .games: "GAMES"
        case .gardenSupplies: "GARDEN_SUPPLIES"
        case .general: "GENERAL"
        case .generalContractors: "GENERAL_CONTRACTORS"
        case .generalGovernment: "GENERAL_GOVERNMENT"
        case .generalSoftware: "GENERAL_SOFTWARE"
        case .generalTelecom: "GENERAL_TELECOM"
        case .giftsAndFlowers: "GIFTS_AND_FLOWERS"
        case .glassPaintAndWallpaperStores: "GLASS_PAINT_AND_WALLPAPER_STORES"
        case .glasswareCrystalStores: "GLASSWARE_CRYSTAL_STORES"
        case .government: "GOVERNMENT"
        case .governmentIdsAndLicenses: "GOVERNMENT_IDS_AND_LICENSES"
        case .governmentLicensedOnLineCasinosOnLineGambling: "GOVERNMENT_LICENSED_ON_LINE_CASINOS_ON_LINE_GAMBLING"
        case .governmentOwnedLotteries: "GOVERNMENT_OWNED_LOTTERIES"
        case .governmentServices: "GOVERNMENT_SERVICES"
        case .graphicAndCommercialDesign: "GRAPHIC_AND_COMMERCIAL_DESIGN"
        case .greetingCards: "GREETING_CARDS"
        case .groceryStoresAndSupermarkets: "GROCERY_STORES_AND_SUPERMARKETS"
        case .hardwareAndTools: "HARDWARE_AND_TOOLS"
        case .hardwareEquipmentAndSupplies: "HARDWARE_EQUIPMENT_AND_SUPPLIES"
        case .hazardousRestrictedAndPerishableItems: "HAZARDOUS_RESTRICTED_AND_PERISHABLE_ITEMS"
        case .healthAndBeautySpas: "HEALTH_AND_BEAUTY_SPAS"
        case .healthAndNutrition: "HEALTH_AND_NUTRITION"
        case .healthAndPersonalCare: "HEALTH_AND_PERSONAL_CARE"
        case .hearingAidsSalesAndSupplies: "HEARING_AIDS_SALES_AND_SUPPLIES"
        case .heatingPlumbingAc: "HEATING_PLUMBING_AC"
        case .highRiskMerchant: "HIGH_RISK_MERCHANT"
        case .hiringServices: "HIRING_SERVICES"
        case .hobbiesToysAndGames: "HOBBIES_TOYS_AND_GAMES"
        case .homeAndGarden: "HOME_AND_GARDEN"
        case .homeAudio: "HOME_AUDIO"
        case .homeDecor: "HOME_DECOR"
        case .homeElectronics: "HOME_ELECTRONICS"
        case .hospitals: "HOSPITALS"
        case .hotelsMotelsInnsResorts: "HOTELS_MOTELS_INNS_RESORTS"
        case .housewares: "HOUSEWARES"
        case .humanPartsAndRemains: "HUMAN_PARTS_AND_REMAINS"
        case .humorousGiftsAndNovelties: "HUMOROUS_GIFTS_AND_NOVELTIES"
        case .hunting: "HUNTING"
        case .idsLicensesAndPassports: "IDS_LICENSES_AND_PASSPORTS"
        case .illegalDrugsAndParaphernalia: "ILLEGAL_DRUGS_AND_PARAPHERNALIA"
        case .industrial: "INDUSTRIAL"
        case .industrialAndManufacturingSupplies: "INDUSTRIAL_AND_MANUFACTURING_SUPPLIES"
        case .insuranceAutoAndHome: "INSURANCE_AUTO_AND_HOME"
        case .insuranceDirect: "INSURANCE_DIRECT"
        case .insuranceLifeAndAnnuity: "INSURANCE_LIFE_AND_ANNUITY"
        case .insuranceSalesUnderwriting: "INSURANCE_SALES_UNDERWRITING"
        case .insuranceUnderwritingPremiums: "INSURANCE_UNDERWRITING_PREMIUMS"
        case .internetAndNetworkServices: "INTERNET_AND_NETWORK_SERVICES"
        case .intraCompanyPurchases: "INTRA_COMPANY_PURCHASES"
        case .laboratoriesDentalMedical: "LABORATORIES_DENTAL_MEDICAL"
        case .landscaping: "LANDSCAPING"
        case .landscapingAndHorticulturalServices: "LANDSCAPING_AND_HORTICULTURAL_SERVICES"
        case .laundryCleaningServices: "LAUNDRY_CLEANING_SERVICES"
        case .legal: "LEGAL"
        case .legalServicesAndAttorneys: "LEGAL_SERVICES_AND_ATTORNEYS"
        case .localDeliveryService: "LOCAL_DELIVERY_SERVICE"
        case .locksmith: "LOCKSMITH"
        case .lodgingAndAccommodations: "LODGING_AND_ACCOMMODATIONS"
        case .lotteryAndContests: "LOTTERY_AND_CONTESTS"
        case .luggageAndLeatherGoods: "LUGGAGE_AND_LEATHER_GOODS"
        case .lumberAndBuildingMaterials: "LUMBER_AND_BUILDING_MATERIALS"
        case .magazines: "MAGAZINES"
        case .maintenanceAndRepairServices: "MAINTENANCE_AND_REPAIR_SERVICES"
        case .makeupAndCosmetics: "MAKEUP_AND_COSMETICS"
        case .manualCashDisbursements: "MANUAL_CASH_DISBURSEMENTS"
        case .massageParlors: "MASSAGE_PARLORS"
        case .medical: "MEDICAL"
        case .medicalAndPharmaceutical: "MEDICAL_AND_PHARMACEUTICAL"
        case .medicalCare: "MEDICAL_CARE"
        case .medicalEquipmentAndSupplies: "MEDICAL_EQUIPMENT_AND_SUPPLIES"
        case .medicalServices: "MEDICAL_SERVICES"
        case .meetingPlanners: "MEETING_PLANNERS"
        case .membershipClubsAndOrganizations: "MEMBERSHIP_CLUBS_AND_ORGANIZATIONS"
        case .membershipCountryClubsGolf: "MEMBERSHIP_COUNTRY_CLUBS_GOLF"
        case .memorabilia: "MEMORABILIA"
        case .menAndBoyClothingAndAccessoryStores: "MEN_AND_BOY_CLOTHING_AND_ACCESSORY_STORES"
        case .menClothing: "MEN_CLOTHING"
        case .merchandise: "MERCHANDISE"
        case .metaphysical: "METAPHYSICAL"
        case .militaria: "MILITARIA"
        case .militaryAndCivilServiceUniforms: "MILITARY_AND_CIVIL_SERVICE_UNIFORMS"
        case .miscAutomotiveAircraftAndFarmEquipmentDealers: "MISC._AUTOMOTIVE_AIRCRAFT_AND_FARM_EQUIPMENT_DEALERS"
        case .miscGeneralMerchandise: "MISC._GENERAL_MERCHANDISE"
        case .miscellaneousGeneralServices: "MISCELLANEOUS_GENERAL_SERVICES"
        case .miscellaneousRepairShopsAndRelatedServices: "MISCELLANEOUS_REPAIR_SHOPS_AND_RELATED_SERVICES"
        case .modelKits: "MODEL_KITS"
        case .moneyTransferMemberFinancialInstitution: "MONEY_TRANSFER_MEMBER_FINANCIAL_INSTITUTION"
        case .moneyTransferMerchant: "MONEY_TRANSFER_MERCHANT"
        case .motionPictureTheaters: "MOTION_PICTURE_THEATERS"
        case .motorFreightCarriersAndTrucking: "MOTOR_FREIGHT_CARRIERS_AND_TRUCKING"
        case .motorHomeAndRecreationalVehicleRental: "MOTOR_HOME_AND_RECREATIONAL_VEHICLE_RENTAL"
        case .motorHomesDealers: "MOTOR_HOMES_DEALERS"
        case .motorVehicleSuppliesAndNewParts: "MOTOR_VEHICLE_SUPPLIES_AND_NEW_PARTS"
        case .motorcycleDealers: "MOTORCYCLE_DEALERS"
        case .motorcycles: "MOTORCYCLES"
        case .movie: "MOVIE"
        case .movieTickets: "MOVIE_TICKETS"
        case .movingAndStorage: "MOVING_AND_STORAGE"
        case .multiLevelMarketing: "MULTI_LEVEL_MARKETING"
        case .musicCdsCassettesAndAlbums: "MUSIC_CDS_CASSETTES_AND_ALBUMS"
        case .musicStoreInstrumentsAndSheetMusic: "MUSIC_STORE_INSTRUMENTS_AND_SHEET_MUSIC"
        case .networking: "NETWORKING"
        case .newAge: "NEW_AGE"
        case .newPartsAndSuppliesMotorVehicle: "NEW_PARTS_AND_SUPPLIES_MOTOR_VEHICLE"
        case .newsDealersAndNewstands: "NEWS_DEALERS_AND_NEWSTANDS"
        case .nonDurableGoods: "NON_DURABLE_GOODS"
        case .nonFiction: "NON_FICTION"
        case .nonProfitPoliticalAndReligion: "NON_PROFIT_POLITICAL_AND_RELIGION"
        case .nonprofit: "NONPROFIT"
        case .novelties: "NOVELTIES"
        case .oemSoftware: "OEM_SOFTWARE"
        case .officeSuppliesAndEquipment: "OFFICE_SUPPLIES_AND_EQUIPMENT"
        case .onlineDating: "ONLINE_DATING"
        case .onlineGaming: "ONLINE_GAMING"
        case .onlineGamingCurrency: "ONLINE_GAMING_CURRENCY"
        case .onlineServices: "ONLINE_SERVICES"
        case .ooutboundTelemarketingMerch: "OOUTBOUND_TELEMARKETING_MERCH"
        case .ophthalmologistsOptometrist: "OPHTHALMOLOGISTS_OPTOMETRIST"
        case .opticiansAndDispensing: "OPTICIANS_AND_DISPENSING"
        case .orthopedicGoodsProsthetics: "ORTHOPEDIC_GOODS_PROSTHETICS"
        case .osteopaths: "OSTEOPATHS"
        case .other: "OTHER"
        case .packageTourOperators: "PACKAGE_TOUR_OPERATORS"
        case .paintball: "PAINTBALL"
        case .paintsVarnishesAndSupplies: "PAINTS_VARNISHES_AND_SUPPLIES"
        case .parkingLotsAndGarages: "PARKING_LOTS_AND_GARAGES"
        case .partsAndAccessories: "PARTS_AND_ACCESSORIES"
        case .pawnShops: "PAWN_SHOPS"
        case .paycheckLenderOrCashAdvance: "PAYCHECK_LENDER_OR_CASH_ADVANCE"
        case .peripherals: "PERIPHERALS"
        case .personalizedGifts: "PERSONALIZED_GIFTS"
        case .petShopsPetFoodAndSupplies: "PET_SHOPS_PET_FOOD_AND_SUPPLIES"
        case .petroleumAndPetroleumProducts: "PETROLEUM_AND_PETROLEUM_PRODUCTS"
        case .petsAndAnimals: "PETS_AND_ANIMALS"
        case .photofinishingLaboratoriesPhotoDeveloping: "PHOTOFINISHING_LABORATORIES_PHOTO_DEVELOPING"
        case .photographicStudiosPortraits: "PHOTOGRAPHIC_STUDIOS_PORTRAITS"
        case .photography: "PHOTOGRAPHY"
        case .physicalGood: "PHYSICAL_GOOD"
        case .pictureVideoProduction: "PICTURE_VIDEO_PRODUCTION"
        case .pieceGoodsNotionsAndOtherDryGoods: "PIECE_GOODS_NOTIONS_AND_OTHER_DRY_GOODS"
        case .plantsAndSeeds: "PLANTS_AND_SEEDS"
        case .plumbingAndHeatingEquipmentsAndSupplies: "PLUMBING_AND_HEATING_EQUIPMENTS_AND_SUPPLIES"
        case .policeRelatedItems: "POLICE_RELATED_ITEMS"
        case .politicalOrganizations: "POLITICAL_ORGANIZATIONS"
        case .postalServicesGovernmentOnly: "POSTAL_SERVICES_GOVERNMENT_ONLY"
        case .posters: "POSTERS"
        case .prepaidAndStoredValueCards: "PREPAID_AND_STORED_VALUE_CARDS"
        case .prescriptionDrugs: "PRESCRIPTION_DRUGS"
        case .promotionalItems: "PROMOTIONAL_ITEMS"
        case .publicWarehousingAndStorage: "PUBLIC_WAREHOUSING_AND_STORAGE"
        case .publishingAndPrinting: "PUBLISHING_AND_PRINTING"
        case .publishingServices: "PUBLISHING_SERVICES"
        case .radarDectors: "RADAR_DECTORS"
        case .radioTelevisionAndStereoRepair: "RADIO_TELEVISION_AND_STEREO_REPAIR"
        case .realEstate: "REAL_ESTATE"
        case .realEstateAgent: "REAL_ESTATE_AGENT"
        case .realEstateAgentsAndManagersRentals: "REAL_ESTATE_AGENTS_AND_MANAGERS_RENTALS"
        case .religionAndSpiritualityForProfit: "RELIGION_AND_SPIRITUALITY_FOR_PROFIT"
        case .religious: "RELIGIOUS"
        case .religiousOrganizations: "RELIGIOUS_ORGANIZATIONS"
        case .remittance: "REMITTANCE"
        case .rentalPropertyManagement: "RENTAL_PROPERTY_MANAGEMENT"
        case .residential: "RESIDENTIAL"
        case .retail: "RETAIL"
        case .retailFineJewelryAndWatches: "RETAIL_FINE_JEWELRY_AND_WATCHES"
        case .reupholsteryAndFurnitureRepair: "REUPHOLSTERY_AND_FURNITURE_REPAIR"
        case .rings: "RINGS"
        case .roofingSidingSheetMetal: "ROOFING_SIDING_SHEET_METAL"
        case .rugsAndCarpets: "RUGS_AND_CARPETS"
        case .schoolsAndColleges: "SCHOOLS_AND_COLLEGES"
        case .scienceFiction: "SCIENCE_FICTION"
        case .scrapbooking: "SCRAPBOOKING"
        case .sculptures: "SCULPTURES"
        case .securitiesBrokersAndDealers: "SECURITIES_BROKERS_AND_DEALERS"
        case .securityAndSurveillance: "SECURITY_AND_SURVEILLANCE"
        case .securityAndSurveillanceEquipment: "SECURITY_AND_SURVEILLANCE_EQUIPMENT"
        case .securityBrokersAndDealers: "SECURITY_BROKERS_AND_DEALERS"
        case .seminars: "SEMINARS"
        case .serviceStations: "SERVICE_STATIONS"
        case .services: "SERVICES"
        case .sewingNeedleworkFabricAndPieceGoodsStores: "SEWING_NEEDLEWORK_FABRIC_AND_PIECE_GOODS_STORES"
        case .shippingAndPacking: "SHIPPING_AND_PACKING"
        case .shoeRepairHatCleaning: "SHOE_REPAIR_HAT_CLEANING"
        case .shoeStores: "SHOE_STORES"
        case .shoes: "SHOES"
        case .snowmobileDealers: "SNOWMOBILE_DEALERS"
        case .software: "SOFTWARE"
        case .specialtyAndMiscFoodStores: "SPECIALTY_AND_MISC._FOOD_STORES"
        case .specialtyCleaningPolishingAndSanitationPreparations: "SPECIALTY_CLEANING_POLISHING_AND_SANITATION_PREPARATIONS"
        case .specialtyOrRarePets: "SPECIALTY_OR_RARE_PETS"
        case .sportGamesAndToys: "SPORT_GAMES_AND_TOYS"
        case .sportingAndRecreationalCamps: "SPORTING_AND_RECREATIONAL_CAMPS"
        case .sportingGoods: "SPORTING_GOODS"
        case .sportsAndOutdoors: "SPORTS_AND_OUTDOORS"
        case .sportsAndRecreation: "SPORTS_AND_RECREATION"
        case .stampAndCoin: "STAMP_AND_COIN"
        case .stationaryPrintingAndWritingPaper: "STATIONARY_PRINTING_AND_WRITING_PAPER"
        case .stenographicAndSecretarialSupportServices: "STENOGRAPHIC_AND_SECRETARIAL_SUPPORT_SERVICES"
        case .stocksBondsSecuritiesAndRelatedCertificates: "STOCKS_BONDS_SECURITIES_AND_RELATED_CERTIFICATES"
        case .storedValueCards: "STORED_VALUE_CARDS"
        case .supplies: "SUPPLIES"
        case .suppliesAndToys: "SUPPLIES_AND_TOYS"
        case .surveillanceEquipment: "SURVEILLANCE_EQUIPMENT"
        case .swimmingPoolsAndSpas: "SWIMMING_POOLS_AND_SPAS"
        case .swimmingPoolsSalesSuppliesServices: "SWIMMING_POOLS_SALES_SUPPLIES_SERVICES"
        case .tailorsAndAlterations: "TAILORS_AND_ALTERATIONS"
        case .taxPayments: "TAX_PAYMENTS"
        case .taxPaymentsGovernmentAgencies: "TAX_PAYMENTS_GOVERNMENT_AGENCIES"
        case .taxicabsAndLimousines: "TAXICABS_AND_LIMOUSINES"
        case .telecommunicationServices: "TELECOMMUNICATION_SERVICES"
        case .telephoneCards: "TELEPHONE_CARDS"
        case .telephoneEquipment: "TELEPHONE_EQUIPMENT"
        case .telephoneServices: "TELEPHONE_SERVICES"
        case .theater: "THEATER"
        case .tireRetreadingAndRepair: "TIRE_RETREADING_AND_REPAIR"
        case .tollOrBridgeFees: "TOLL_OR_BRIDGE_FEES"
        case .toolsAndEquipment: "TOOLS_AND_EQUIPMENT"
        case .touristAttractionsAndExhibits: "TOURIST_ATTRACTIONS_AND_EXHIBITS"
        case .towingService: "TOWING_SERVICE"
        case .toysAndGames: "TOYS_AND_GAMES"
        case .tradeAndVocationalSchools: "TRADE_AND_VOCATIONAL_SCHOOLS"
        case .trademarkInfringement: "TRADEMARK_INFRINGEMENT"
        case .trailerParksAndCampgrounds: "TRAILER_PARKS_AND_CAMPGROUNDS"
        case .trainingServices: "TRAINING_SERVICES"
        case .transportationServices: "TRANSPORTATION_SERVICES"
        case .travel: "TRAVEL"
        case .truckAndUtilityTrailerRentals: "TRUCK_AND_UTILITY_TRAILER_RENTALS"
        case .truckStop: "TRUCK_STOP"
        case .typesettingPlateMakingAndRelatedServices: "TYPESETTING_PLATE_MAKING_AND_RELATED_SERVICES"
        case .usedMerchandiseAndSecondhandStores: "USED_MERCHANDISE_AND_SECONDHAND_STORES"
        case .usedPartsMotorVehicle: "USED_PARTS_MOTOR_VEHICLE"
        case .utilities: "UTILITIES"
        case .utilitiesElectricGasWaterSanitary: "UTILITIES_ELECTRIC_GAS_WATER_SANITARY"
        case .varietyStores: "VARIETY_STORES"
        case .vehicleSales: "VEHICLE_SALES"
        case .vehicleServiceAndAccessories: "VEHICLE_SERVICE_AND_ACCESSORIES"
        case .videoEquipment: "VIDEO_EQUIPMENT"
        case .videoGameArcadesEstablish: "VIDEO_GAME_ARCADES_ESTABLISH"
        case .videoGamesAndSystems: "VIDEO_GAMES_AND_SYSTEMS"
        case .videoTapeRentalStores: "VIDEO_TAPE_RENTAL_STORES"
        case .vintageAndCollectibleVehicles: "VINTAGE_AND_COLLECTIBLE_VEHICLES"
        case .vintageAndCollectibles: "VINTAGE_AND_COLLECTIBLES"
        case .vitaminsAndSupplements: "VITAMINS_AND_SUPPLEMENTS"
        case .vocationalAndTradeSchools: "VOCATIONAL_AND_TRADE_SCHOOLS"
        case .watchClockAndJewelryRepair: "WATCH_CLOCK_AND_JEWELRY_REPAIR"
        case .webHostingAndDesign: "WEB_HOSTING_AND_DESIGN"
        case .weldingRepair: "WELDING_REPAIR"
        case .wholesaleClubs: "WHOLESALE_CLUBS"
        case .wholesaleFloristSuppliers: "WHOLESALE_FLORIST_SUPPLIERS"
        case .wholesalePrescriptionDrugs: "WHOLESALE_PRESCRIPTION_DRUGS"
        case .wildlifeProducts: "WILDLIFE_PRODUCTS"
        case .wireTransfer: "WIRE_TRANSFER"
        case .wireTransferAndMoneyOrder: "WIRE_TRANSFER_AND_MONEY_ORDER"
        case .womenAccessorySpeciality: "WOMEN_ACCESSORY_SPECIALITY"
        case .womenClothing: "WOMEN_CLOTHING"
        case .otherValue(let value): value
        }
    }
}

extension PayPalContracts.API.V1.Catalogs.Products.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case physical
        case digital
        case service
        case other(String)
    }
}

extension PayPalContracts.API.V1.Catalogs.Products.Request.Create {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case acRefrigerationRepair
        case academicSoftware
        case accessories
        case accounting
        case adult
        case advertising
        case affiliatedAutoRental
        case agencies
        case aggregators
        case agriculturalCooperativeForMailOrder
        case airCarriersAirlines
        case airlines
        case airportsFlyingFields
        case alcoholicBeverages
        case amusementParksCarnivals
        case animation
        case antiques
        case appliances
        case aquariamsSeaquariumsDolphinariums
        case architecturalEngineeringAndSurveyingServices
        case artAndCraftSupplies
        case artDealersAndGalleries
        case artifactsGraveRelatedAndNativeAmericanCrafts
        case artsAndCrafts
        case artsCraftsAndCollectibles
        case audioBooks
        case autoAssociationsClubs
        case autoDealerUsedOnly
        case autoRentals
        case autoService
        case automatedFuelDispensers
        case automobileAssociations
        case automotive
        case automotiveRepairShopsNonDealer
        case automotiveTopAndBodyShops
        case aviation
        case babiesClothingAndSupplies
        case baby
        case bandsOrchestrasEntertainers
        case barbies
        case bathAndBody
        case batteries
        case beanBabies
        case beauty
        case beautyAndFragrances
        case bedAndBath
        case bicycleShopsSalesAndService
        case bicyclesAndAccessories
        case billiardPoolEstablishments
        case boatDealers
        case boatRentalsAndLeasing
        case boatingSailingAndAccessories
        case books
        case booksAndMagazines
        case booksManuscripts
        case booksPeriodicalsAndNewspapers
        case bowlingAlleys
        case bulletinBoard
        case busLine
        case busLinesChartersTourBuses
        case business
        case businessAndSecretarialSchools
        case buyingAndShoppingServicesAndClubs
        case cableSatelliteAndOtherPayTelevisionAndRadioServices
        case cableSatelliteAndOtherPayTvAndRadio
        case cameraAndPhotographicSupplies
        case cameras
        case camerasAndPhotography
        case camperRecreationalAndUtilityTrailerDealers
        case campingAndOutdoors
        case campingAndSurvival
        case carAndTruckDealers
        case carAndTruckDealersUsedOnly
        case carAudioAndElectronics
        case carRentalAgency
        case catalogMerchant
        case catalogRetailMerchant
        case cateringServices
        case charity
        case checkCashier
        case childCareServices
        case childrenBooks
        case chiropodistsPodiatrists
        case chiropractors
        case cigarStoresAndStands
        case civicSocialFraternalAssociations
        case civilSocialFratAssociations
        case clothing
        case clothingAccessoriesAndShoes
        case clothingRental
        case coffeeAndTea
        case coinOperatedBanksAndCasinos
        case collectibles
        case collectionAgency
        case collegesAndUniversities
        case commercialEquipment
        case commercialFootwear
        case commercialPhotography
        case commercialPhotographyArtAndGraphics
        case commercialSportsProfessiona
        case commoditiesAndFuturesExchange
        case computerAndDataProcessingServices
        case computerHardwareAndSoftware
        case computerMaintenanceRepairAndServicesNotElsewhereClas
        case construction
        case constructionMaterialsNotElsewhereClassified
        case consultingServices
        case consumerCreditReportingAgencies
        case convalescentHomes
        case cosmeticStores
        case counselingServicesDebtMarriagePersonal
        case counterfeitCurrencyAndStamps
        case counterfeitItems
        case countryClubs
        case courierServices
        case courierServicesAirAndGroundAndFreightForwarders
        case courtCostsAlimnyChildSupt
        case courtCostsIncludingAlimonyAndChildSupportCourtsOfLaw
        case creditCards
        case creditUnion
        case cultureAndReligion
        case dairyProductsStores
        case danceHallsStudiosAndSchools
        case decorative
        case dental
        case dentistsAndOrthodontists
        case departmentStores
        case desktopPcs
        case devices
        case diecastToysVehicles
        case digitalGames
        case digitalMediaBooksMoviesMusic
        case directMarketing
        case directMarketingCatalogMerchant
        case directMarketingInboundTele
        case directMarketingOutboundTele
        case directMarketingSubscription
        case discountStores
        case doorToDoorSales
        case draperyWindowCoveringAndUpholstery
        case drinkingPlaces
        case drugstore
        case durableGoods
        case ecommerceDevelopment
        case ecommerceServices
        case educationalAndTextbooks
        case electricRazorStores
        case electricalAndSmallApplianceRepair
        case electricalContractors
        case electricalPartsAndEquipment
        case electronicCash
        case elementaryAndSecondarySchools
        case employment
        case entertainers
        case entertainmentAndMedia
        case equipToolFurnitureAndApplianceRentalAndLeasing
        case escrow
        case eventAndWeddingPlanning
        case exerciseAndFitness
        case exerciseEquipment
        case exterminatingAndDisinfectingServices
        case fabricsAndSewing
        case familyClothingStores
        case fashionJewelry
        case fastFoodRestaurants
        case fictionAndNonfiction
        case financeCompany
        case financialAndInvestmentAdvice
        case financialInstitutionsMerchandiseAndServices
        case firearmAccessories
        case firearmsWeaponsAndKnives
        case fireplaceAndFireplaceScreens
        case fireworks
        case fishing
        case florists
        case flowers
        case foodDrinkAndNutrition
        case foodProducts
        case foodRetailAndService
        case fragrancesAndPerfumes
        case freezerAndLockerMeatProvisioners
        case fuelDealersFuelOilWoodAndCoal
        case fuelDealersNonAutomotive
        case funeralServicesAndCrematories
        case furnishingAndDecorating
        case furniture
        case furriersAndFurShops
        case gadgetsAndOtherElectronics
        case gambling
        case gameSoftware
        case games
        case gardenSupplies
        case general
        case generalContractors
        case generalGovernment
        case generalSoftware
        case generalTelecom
        case giftsAndFlowers
        case glassPaintAndWallpaperStores
        case glasswareCrystalStores
        case government
        case governmentIdsAndLicenses
        case governmentLicensedOnLineCasinosOnLineGambling
        case governmentOwnedLotteries
        case governmentServices
        case graphicAndCommercialDesign
        case greetingCards
        case groceryStoresAndSupermarkets
        case hardwareAndTools
        case hardwareEquipmentAndSupplies
        case hazardousRestrictedAndPerishableItems
        case healthAndBeautySpas
        case healthAndNutrition
        case healthAndPersonalCare
        case hearingAidsSalesAndSupplies
        case heatingPlumbingAc
        case highRiskMerchant
        case hiringServices
        case hobbiesToysAndGames
        case homeAndGarden
        case homeAudio
        case homeDecor
        case homeElectronics
        case hospitals
        case hotelsMotelsInnsResorts
        case housewares
        case humanPartsAndRemains
        case humorousGiftsAndNovelties
        case hunting
        case idsLicensesAndPassports
        case illegalDrugsAndParaphernalia
        case industrial
        case industrialAndManufacturingSupplies
        case insuranceAutoAndHome
        case insuranceDirect
        case insuranceLifeAndAnnuity
        case insuranceSalesUnderwriting
        case insuranceUnderwritingPremiums
        case internetAndNetworkServices
        case intraCompanyPurchases
        case laboratoriesDentalMedical
        case landscaping
        case landscapingAndHorticulturalServices
        case laundryCleaningServices
        case legal
        case legalServicesAndAttorneys
        case localDeliveryService
        case locksmith
        case lodgingAndAccommodations
        case lotteryAndContests
        case luggageAndLeatherGoods
        case lumberAndBuildingMaterials
        case magazines
        case maintenanceAndRepairServices
        case makeupAndCosmetics
        case manualCashDisbursements
        case massageParlors
        case medical
        case medicalAndPharmaceutical
        case medicalCare
        case medicalEquipmentAndSupplies
        case medicalServices
        case meetingPlanners
        case membershipClubsAndOrganizations
        case membershipCountryClubsGolf
        case memorabilia
        case menAndBoyClothingAndAccessoryStores
        case menClothing
        case merchandise
        case metaphysical
        case militaria
        case militaryAndCivilServiceUniforms
        case miscAutomotiveAircraftAndFarmEquipmentDealers
        case miscGeneralMerchandise
        case miscellaneousGeneralServices
        case miscellaneousRepairShopsAndRelatedServices
        case modelKits
        case moneyTransferMemberFinancialInstitution
        case moneyTransferMerchant
        case motionPictureTheaters
        case motorFreightCarriersAndTrucking
        case motorHomeAndRecreationalVehicleRental
        case motorHomesDealers
        case motorVehicleSuppliesAndNewParts
        case motorcycleDealers
        case motorcycles
        case movie
        case movieTickets
        case movingAndStorage
        case multiLevelMarketing
        case musicCdsCassettesAndAlbums
        case musicStoreInstrumentsAndSheetMusic
        case networking
        case newAge
        case newPartsAndSuppliesMotorVehicle
        case newsDealersAndNewstands
        case nonDurableGoods
        case nonFiction
        case nonProfitPoliticalAndReligion
        case nonprofit
        case novelties
        case oemSoftware
        case officeSuppliesAndEquipment
        case onlineDating
        case onlineGaming
        case onlineGamingCurrency
        case onlineServices
        case ooutboundTelemarketingMerch
        case ophthalmologistsOptometrist
        case opticiansAndDispensing
        case orthopedicGoodsProsthetics
        case osteopaths
        case other
        case packageTourOperators
        case paintball
        case paintsVarnishesAndSupplies
        case parkingLotsAndGarages
        case partsAndAccessories
        case pawnShops
        case paycheckLenderOrCashAdvance
        case peripherals
        case personalizedGifts
        case petShopsPetFoodAndSupplies
        case petroleumAndPetroleumProducts
        case petsAndAnimals
        case photofinishingLaboratoriesPhotoDeveloping
        case photographicStudiosPortraits
        case photography
        case physicalGood
        case pictureVideoProduction
        case pieceGoodsNotionsAndOtherDryGoods
        case plantsAndSeeds
        case plumbingAndHeatingEquipmentsAndSupplies
        case policeRelatedItems
        case politicalOrganizations
        case postalServicesGovernmentOnly
        case posters
        case prepaidAndStoredValueCards
        case prescriptionDrugs
        case promotionalItems
        case publicWarehousingAndStorage
        case publishingAndPrinting
        case publishingServices
        case radarDectors
        case radioTelevisionAndStereoRepair
        case realEstate
        case realEstateAgent
        case realEstateAgentsAndManagersRentals
        case religionAndSpiritualityForProfit
        case religious
        case religiousOrganizations
        case remittance
        case rentalPropertyManagement
        case residential
        case retail
        case retailFineJewelryAndWatches
        case reupholsteryAndFurnitureRepair
        case rings
        case roofingSidingSheetMetal
        case rugsAndCarpets
        case schoolsAndColleges
        case scienceFiction
        case scrapbooking
        case sculptures
        case securitiesBrokersAndDealers
        case securityAndSurveillance
        case securityAndSurveillanceEquipment
        case securityBrokersAndDealers
        case seminars
        case serviceStations
        case services
        case sewingNeedleworkFabricAndPieceGoodsStores
        case shippingAndPacking
        case shoeRepairHatCleaning
        case shoeStores
        case shoes
        case snowmobileDealers
        case software
        case specialtyAndMiscFoodStores
        case specialtyCleaningPolishingAndSanitationPreparations
        case specialtyOrRarePets
        case sportGamesAndToys
        case sportingAndRecreationalCamps
        case sportingGoods
        case sportsAndOutdoors
        case sportsAndRecreation
        case stampAndCoin
        case stationaryPrintingAndWritingPaper
        case stenographicAndSecretarialSupportServices
        case stocksBondsSecuritiesAndRelatedCertificates
        case storedValueCards
        case supplies
        case suppliesAndToys
        case surveillanceEquipment
        case swimmingPoolsAndSpas
        case swimmingPoolsSalesSuppliesServices
        case tailorsAndAlterations
        case taxPayments
        case taxPaymentsGovernmentAgencies
        case taxicabsAndLimousines
        case telecommunicationServices
        case telephoneCards
        case telephoneEquipment
        case telephoneServices
        case theater
        case tireRetreadingAndRepair
        case tollOrBridgeFees
        case toolsAndEquipment
        case touristAttractionsAndExhibits
        case towingService
        case toysAndGames
        case tradeAndVocationalSchools
        case trademarkInfringement
        case trailerParksAndCampgrounds
        case trainingServices
        case transportationServices
        case travel
        case truckAndUtilityTrailerRentals
        case truckStop
        case typesettingPlateMakingAndRelatedServices
        case usedMerchandiseAndSecondhandStores
        case usedPartsMotorVehicle
        case utilities
        case utilitiesElectricGasWaterSanitary
        case varietyStores
        case vehicleSales
        case vehicleServiceAndAccessories
        case videoEquipment
        case videoGameArcadesEstablish
        case videoGamesAndSystems
        case videoTapeRentalStores
        case vintageAndCollectibleVehicles
        case vintageAndCollectibles
        case vitaminsAndSupplements
        case vocationalAndTradeSchools
        case watchClockAndJewelryRepair
        case webHostingAndDesign
        case weldingRepair
        case wholesaleClubs
        case wholesaleFloristSuppliers
        case wholesalePrescriptionDrugs
        case wildlifeProducts
        case wireTransfer
        case wireTransferAndMoneyOrder
        case womenAccessorySpeciality
        case womenClothing
        case otherValue(String)
    }
}
