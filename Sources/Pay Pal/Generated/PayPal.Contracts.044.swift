public import Coder
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Pay_Pal_Types
public import Pay_Pal_Types_1

extension PayPalContracts.API.V1.Shipping {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Trackers: Trackers.Interface, Sendable {
        public protocol Interface {
            func list(_ query: PayPalContracts.API.V1.Shipping.Trackers.Request.ListQuery) async throws(PayPal.Failure) -> PayPal.TrackingTracker
            func create(_ request: PayPalContracts.API.V1.Shipping.Trackers.Request.Create) async throws(PayPal.Failure) -> PayPal.TrackerIdentifierCollection
            func get(id: String, _ query: PayPalContracts.API.V1.Shipping.Trackers.Request.GetQuery) async throws(PayPal.Failure) -> PayPal.TrackingTracker
            func replace(id: String, _ request: PayPalContracts.API.V1.Shipping.Trackers.Request.Replace) async throws(PayPal.Failure)
        }
    }
}

extension PayPalContracts.API.V1.Shipping.Trackers: HTTP.Interface {}

extension PayPalContracts.API.V1.Shipping.Trackers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/shipping/trackers"
        HTTP.Query.form(PayPalContracts.API.V1.Shipping.Trackers.Request.ListQuery.self)
    }
}

extension PayPalContracts.API.V1.Shipping.Trackers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/shipping/trackers"
        HTTP.Body.json(PayPalContracts.API.V1.Shipping.Trackers.Request.Create.self)
    }
}

extension PayPalContracts.API.V1.Shipping.Trackers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/shipping/trackers"
        \.id
        HTTP.Query.form(PayPalContracts.API.V1.Shipping.Trackers.Request.GetQuery.self)
    }
}

extension PayPalContracts.API.V1.Shipping.Trackers.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/shipping/trackers"
        \.id
        HTTP.Body.json(PayPalContracts.API.V1.Shipping.Trackers.Request.Replace.self)
    }
}

extension PayPalContracts.API.V1.Shipping.Trackers {
    public enum Request {}
}

extension PayPalContracts.API.V1.Shipping.Trackers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var transactionId: String
        public var trackingNumber: String?
        public var accountId: String?

        public init(transactionId: String, trackingNumber: String? = nil, accountId: String? = nil) {
            self.transactionId = transactionId
            self.trackingNumber = trackingNumber
            self.accountId = accountId
        }
    }
}

extension PayPalContracts.API.V1.Shipping.Trackers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var trackers: [PayPal.TrackingTracker]?
        public var links: [PayPal.VaultLinkDescription]?

        public init(trackers: [PayPal.TrackingTracker]? = nil, links: [PayPal.VaultLinkDescription]? = nil) {
            self.trackers = trackers
            self.links = links
        }
    }
}

extension PayPalContracts.API.V1.Shipping.Trackers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var accountId: String?

        public init(accountId: String? = nil) {
            self.accountId = accountId
        }
    }
}

extension PayPalContracts.API.V1.Shipping.Trackers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var transactionId: String
        public var status: PayPalContracts.API.V1.Shipping.Trackers.Request.Replace.Status
        public var trackingNumber: String?
        public var trackingNumberType: PayPalContracts.API.V1.Shipping.Trackers.Request.Replace.TrackingNumberType?
        public var shipmentDate: String?
        public var carrier: PayPalContracts.API.V1.Shipping.Trackers.Request.Replace.Carrier?
        public var carrierNameOther: String?
        public var postagePaymentId: String?
        public var notifyBuyer: Bool?
        public var quantity: Int64?
        public var trackingNumberValidated: Bool?
        public var lastUpdatedTime: String?
        public var shipmentDirection: PayPalContracts.API.V1.Shipping.Trackers.Request.Replace.ShipmentDirection?
        public var shipmentUploader: PayPalContracts.API.V1.Shipping.Trackers.Request.Replace.ShipmentUploader?
        public var accountId: String?
        public var trackingUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var links: [PayPal.VaultLinkDescription]?

        public init(
            transactionId: String,
            status: PayPalContracts.API.V1.Shipping.Trackers.Request.Replace.Status,
            trackingNumber: String? = nil,
            trackingNumberType: PayPalContracts.API.V1.Shipping.Trackers.Request.Replace.TrackingNumberType? = nil,
            shipmentDate: String? = nil,
            carrier: PayPalContracts.API.V1.Shipping.Trackers.Request.Replace.Carrier? = nil,
            carrierNameOther: String? = nil,
            postagePaymentId: String? = nil,
            notifyBuyer: Bool? = nil,
            quantity: Int64? = nil,
            trackingNumberValidated: Bool? = nil,
            lastUpdatedTime: String? = nil,
            shipmentDirection: PayPalContracts.API.V1.Shipping.Trackers.Request.Replace.ShipmentDirection? = nil,
            shipmentUploader: PayPalContracts.API.V1.Shipping.Trackers.Request.Replace.ShipmentUploader? = nil,
            accountId: String? = nil,
            trackingUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            links: [PayPal.VaultLinkDescription]? = nil
        ) {
            self.transactionId = transactionId
            self.status = status
            self.trackingNumber = trackingNumber
            self.trackingNumberType = trackingNumberType
            self.shipmentDate = shipmentDate
            self.carrier = carrier
            self.carrierNameOther = carrierNameOther
            self.postagePaymentId = postagePaymentId
            self.notifyBuyer = notifyBuyer
            self.quantity = quantity
            self.trackingNumberValidated = trackingNumberValidated
            self.lastUpdatedTime = lastUpdatedTime
            self.shipmentDirection = shipmentDirection
            self.shipmentUploader = shipmentUploader
            self.accountId = accountId
            self.trackingUrl = trackingUrl
            self.links = links
        }
    }
}

extension PayPalContracts.API.V1.Shipping.Trackers.Request.Replace.TrackingNumberType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CARRIER_PROVIDED": .carrierProvided
            case "E2E_PARTNER_PROVIDED": .e2ePartnerProvided
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .carrierProvided: "CARRIER_PROVIDED"
        case .e2ePartnerProvided: "E2E_PARTNER_PROVIDED"
        case .other(let value): value
        }
    }
}

extension PayPalContracts.API.V1.Shipping.Trackers.Request.Replace.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CANCELLED": .cancelled
            case "DELIVERED": .delivered
            case "LOCAL_PICKUP": .localPickup
            case "ON_HOLD": .onHold
            case "SHIPPED": .shipped
            case "SHIPMENT_CREATED": .shipmentCreated
            case "DROPPED_OFF": .droppedOff
            case "IN_TRANSIT": .inTransit
            case "RETURNED": .returned
            case "LABEL_PRINTED": .labelPrinted
            case "ERROR": .error
            case "UNCONFIRMED": .unconfirmed
            case "PICKUP_FAILED": .pickupFailed
            case "DELIVERY_DELAYED": .deliveryDelayed
            case "DELIVERY_SCHEDULED": .deliveryScheduled
            case "DELIVERY_FAILED": .deliveryFailed
            case "INRETURN": .inreturn
            case "IN_PROCESS": .inProcess
            case "NEW": .new
            case "VOID": .void
            case "PROCESSED": .processed
            case "NOT_SHIPPED": .notShipped
            case "COMPLETED": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cancelled: "CANCELLED"
        case .delivered: "DELIVERED"
        case .localPickup: "LOCAL_PICKUP"
        case .onHold: "ON_HOLD"
        case .shipped: "SHIPPED"
        case .shipmentCreated: "SHIPMENT_CREATED"
        case .droppedOff: "DROPPED_OFF"
        case .inTransit: "IN_TRANSIT"
        case .returned: "RETURNED"
        case .labelPrinted: "LABEL_PRINTED"
        case .error: "ERROR"
        case .unconfirmed: "UNCONFIRMED"
        case .pickupFailed: "PICKUP_FAILED"
        case .deliveryDelayed: "DELIVERY_DELAYED"
        case .deliveryScheduled: "DELIVERY_SCHEDULED"
        case .deliveryFailed: "DELIVERY_FAILED"
        case .inreturn: "INRETURN"
        case .inProcess: "IN_PROCESS"
        case .new: "NEW"
        case .void: "VOID"
        case .processed: "PROCESSED"
        case .notShipped: "NOT_SHIPPED"
        case .completed: "COMPLETED"
        case .other(let value): value
        }
    }
}

extension PayPalContracts.API.V1.Shipping.Trackers.Request.Replace.Carrier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "2EBOX": ._2Ebox
            case "360LION": ._360Lion
            case "3JMSLOGISTICS": ._3Jmslogistics
            case "4_72": ._472
            case "6LS": ._6Ls
            case "A1POST": .a1post
            case "AAA_COOPER": .aaaCooper
            case "ABCUSTOM": .abcustom
            case "ABXEXPRESS_MY": .abxexpressMy
            case "ACOMMMERCE": .acommmerce
            case "ACSWORLDWIDE": .acsworldwide
            case "ACS_GR": .acsGr
            case "ADERONLINE": .aderonline
            case "ADICIONAL": .adicional
            case "ADSONE": .adsone
            case "ADUIEPYLE": .aduiepyle
            case "AERONET": .aeronet
            case "AEX": .aex
            case "AFLLOG_FTP": .afllogFtp
            case "AGILITY": .agility
            case "AIRMEE_WEBHOOK": .airmeeWebhook
            case "AIR_CANADA_GLOBAL": .airCanadaGlobal
            case "ALFATREX": .alfatrex
            case "ALLIEDEXPRESS": .alliedexpress
            case "ALLJOY": .alljoy
            case "ALPHAFAST": .alphafast
            case "ALWAYS_EXPRESS": .alwaysExpress
            case "AMAZON": .amazon
            case "AMAZON_FBA_SWISHIP": .amazonFbaSwiship
            case "AMAZON_SHIP_MCF": .amazonShipMcf
            case "AMSTAN": .amstan
            case "AMS_GRP": .amsGrp
            case "ANDREANI": .andreani
            case "ANICAM_BOX": .anicamBox
            case "ANJUN": .anjun
            case "ANSERX": .anserx
            case "AN_POST": .anPost
            case "AO_COURIER": .aoCourier
            case "AO_DEUTSCHLAND": .aoDeutschland
            case "APC_OVERNIGHT": .apcOvernight
            case "APC_OVERNIGHT_CONNUM": .apcOvernightConnum
            case "APG": .apg
            case "APRISAEXPRESS": .aprisaexpress
            case "AQUILINE": .aquiline
            case "ARAMEX": .aramex
            case "ARAMEX_AU": .aramexAu
            case "ARCO_SPEDIZIONI": .arcoSpedizioni
            case "ARE_EMIRATES_POST": .areEmiratesPost
            case "ARG_OCA": .argOca
            case "ARK_LOGISTICS": .arkLogistics
            case "ASE": .ase
            case "ASENDIA_HK": .asendiaHk
            case "ASENDIA_UK": .asendiaUk
            case "ASENDIA_USA": .asendiaUsa
            case "ASIGNA": .asigna
            case "AUPOST_CN": .aupostCn
            case "AUSTRIAN_POST_EXPRESS": .austrianPostExpress
            case "AUS_STARTRACK": .ausStartrack
            case "AUS_TOLL": .ausToll
            case "AU_AUSTRIAN_POST": .auAustrianPost
            case "AU_AU_POST": .auAuPost
            case "AU_TNT": .auTnt
            case "AVERITT": .averitt
            case "BEL_DHL": .belDhl
            case "BEL_RS": .belRs
            case "BESTWAYPARCEL": .bestwayparcel
            case "BE_BPOST": .beBpost
            case "BE_KIALA": .beKiala
            case "BG_BULGARIAN_POST": .bgBulgarianPost
            case "BH_POSTA": .bhPosta
            case "BH_WORLDWIDE": .bhWorldwide
            case "BIRDSYSTEM": .birdsystem
            case "BJSHOMEDELIVERY": .bjshomedelivery
            case "BLINKLASTMILE": .blinklastmile
            case "BLR_BELPOST": .blrBelpost
            case "BLUECARE": .bluecare
            case "BLUESTAR": .bluestar
            case "BLUEX": .bluex
            case "BNEED": .bneed
            case "BOMBINOEXP": .bombinoexp
            case "BOND": .bond
            case "BONDSCOURIERS": .bondscouriers
            case "BORDEREXPRESS": .borderexpress
            case "BOX_BERRY": .boxBerry
            case "BPOST_INT": .bpostInt
            case "BRA_CORREIOS": .braCorreios
            case "BRING": .bring
            case "BROUWER_TRANSPORT": .brouwerTransport
            case "BRT_IT": .brtIt
            case "BRT_IT_PARCELID": .brtItParcelid
            case "BRT_IT_SENDER_REF": .brtItSenderRef
            case "BUDBEE_WEBHOOK": .budbeeWebhook
            case "BUYLOGIC": .buylogic
            case "B_TWO_C_EUROPE": .bTwoCEurope
            case "CAE_DELIVERS": .caeDelivers
            case "CAINIAO": .cainiao
            case "CARIBOU": .caribou
            case "CARRIERS": .carriers
            case "CARRY_FLAP": .carryFlap
            case "CA_CANADA_POST": .caCanadaPost
            case "CA_CANPAR": .caCanpar
            case "CA_GREYHOUND": .caGreyhound
            case "CA_PUROLATOR": .caPurolator
            case "CBL_LOGISTICA": .cblLogistica
            case "CDEK": .cdek
            case "CDEK_TR": .cdekTr
            case "CELERITAS": .celeritas
            case "CELLO_SQUARE": .celloSquare
            case "CESKA_CZ": .ceskaCz
            case "CEVA": .ceva
            case "CFL_LOGISTICS": .cflLogistics
            case "CGS_EXPRESS": .cgsExpress
            case "CHAMPION_LOGISTICS": .championLogistics
            case "CHITCHATS": .chitchats
            case "CHOIR_EXP": .choirExp
            case "CHROBINSON": .chrobinson
            case "CHRONOPOST_FR": .chronopostFr
            case "CHUKOU1": .chukou1
            case "CH_SWISS_POST_PRIORITY": .chSwissPostPriority
            case "CITYLINK_MY": .citylinkMy
            case "CJPACKET": .cjpacket
            case "CJ_CENTURY": .cjCentury
            case "CJ_GLS": .cjGls
            case "CJ_HK_INTERNATIONAL": .cjHkInternational
            case "CJ_INT_MY": .cjIntMy
            case "CJ_KR": .cjKr
            case "CJ_LOGISTICS": .cjLogistics
            case "CJ_TH": .cjTh
            case "CLEVY_LINKS": .clevyLinks
            case "CLE_LOGISTICS": .cleLogistics
            case "CLOUDWISH_ASIA": .cloudwishAsia
            case "CNDEXPRESS": .cndexpress
            case "CNEXPS": .cnexps
            case "CNWANGTONG": .cnwangtong
            case "CN_17POST": .cn17Post
            case "CN_BESTEXPRESS": .cnBestexpress
            case "CN_BOXC": .cnBoxc
            case "CN_CHINA_POST_EMS": .cnChinaPostEms
            case "CN_DPEX": .cnDpex
            case "CN_EMS": .cnEms
            case "CN_EQUICK": .cnEquick
            case "CN_JCEX": .cnJcex
            case "CN_PAYPAL_PACKAGE": .cnPaypalPackage
            case "CN_POST56": .cnPost56
            case "CN_SF_EXPRESS": .cnSfExpress
            case "CN_STO": .cnSto
            case "CN_WEDO": .cnWedo
            case "CN_WISHPOST": .cnWishpost
            case "CN_YUNDA": .cnYunda
            case "COLIS_PRIVE": .colisPrive
            case "COLLECTCO": .collectco
            case "COLLIVERY": .collivery
            case "COMET_TECH": .cometTech
            case "CONTINENTAL": .continental
            case "CON_WAY": .conWay
            case "COORDINADORA": .coordinadora
            case "COPA_COURIER": .copaCourier
            case "COPE": .cope
            case "CORPORATECOURIERS_WEBHOOK": .corporatecouriersWebhook
            case "CORREOS_DE_MEXICO": .correosDeMexico
            case "CORREOS_ES": .correosEs
            case "CORREOS_EXPRESS": .correosExpress
            case "CORREO_UY": .correoUy
            case "COSTMETICSNOW": .costmeticsnow
            case "COURANT_PLUS": .courantPlus
            case "COUREX": .courex
            case "COURIERS_PLEASE": .couriersPlease
            case "CPACKET": .cpacket
            case "CPEX": .cpex
            case "CROSHOT": .croshot
            case "CSE": .cse
            case "CTC_EXPRESS": .ctcExpress
            case "CUBYN": .cubyn
            case "CUCKOOEXPRESS": .cuckooexpress
            case "CYPRUS_POST_CYP": .cyprusPostCyp
            case "DAIGLOBALTRACK": .daiglobaltrack
            case "DAJIN": .dajin
            case "DANSKE_FRAGT": .danskeFragt
            case "DAWN_WING": .dawnWing
            case "DAYTON_FREIGHT": .daytonFreight
            case "DBSCHENKER_B2B": .dbschenkerB2b
            case "DBSCHENKER_SE": .dbschenkerSe
            case "DBSCHENKER_SV": .dbschenkerSv
            case "DDEXPRESS": .ddexpress
            case "DEALERSEND": .dealersend
            case "DELIVERYONTIME": .deliveryontime
            case "DELNEXT": .delnext
            case "DELTEC_UK": .deltecUk
            case "DEMANDSHIP": .demandship
            case "DESCARTES": .descartes
            case "DESIGNERTRANSPORT_WEBHOOK": .designertransportWebhook
            case "DESTINY": .destiny
            case "DEX_I": .dexI
            case "DE_ASENDIA": .deAsendia
            case "DE_DEUTSCHE": .deDeutsche
            case "DE_DEUTSCHE_POST_DHL_WITHIN_EUROPE_TRACKNET": .deDeutschePostDhlWithinEuropeTracknet
            case "DE_DHL_EXPRESS": .deDhlExpress
            case "DE_DPD_DELISTRACK": .deDpdDelistrack
            case "DE_GLS": .deGls
            case "DHL": .dhl
            case "DHL_ACTIVE_TRACING": .dhlActiveTracing
            case "DHL_AU": .dhlAu
            case "DHL_BENELUX": .dhlBenelux
            case "DHL_ECOMERCE_ASA": .dhlEcomerceAsa
            case "DHL_ES": .dhlEs
            case "DHL_FR": .dhlFr
            case "DHL_FREIGHT": .dhlFreight
            case "DHL_GLOBAL_MAIL_ASIA": .dhlGlobalMailAsia
            case "DHL_HK": .dhlHk
            case "DHL_JP": .dhlJp
            case "DHL_PARCEL_ES": .dhlParcelEs
            case "DHL_PARCEL_NL": .dhlParcelNl
            case "DHL_PARCEL_RU": .dhlParcelRu
            case "DHL_PL": .dhlPl
            case "DHL_REFR": .dhlRefr
            case "DHL_SG": .dhlSg
            case "DHL_SUPPLY_CHAIN": .dhlSupplyChain
            case "DHL_UK": .dhlUk
            case "DIAMOND_EUROGISTICS": .diamondEurogistics
            case "DICOM": .dicom
            case "DIDADI": .didadi
            case "DIMERCO": .dimerco
            case "DIRECTCOURIERS": .directcouriers
            case "DIRECTLOG": .directlog
            case "DIRECTPARCELS": .directparcels
            case "DMM_NETWORK": .dmmNetwork
            case "DMS_MATRIX": .dmsMatrix
            case "DOBROPOST": .dobropost
            case "DOORA": .doora
            case "DOORDASH_WEBHOOK": .doordashWebhook
            case "DPD": .dpd
            case "DPD_DELISTRACK": .dpdDelistrack
            case "DPD_FR": .dpdFr
            case "DPD_HGRY": .dpdHgry
            case "DPD_HK": .dpdHk
            case "DPD_IR": .dpdIr
            case "DPD_LOCAL": .dpdLocal
            case "DPD_LOCAL_REF": .dpdLocalRef
            case "DPD_POLAND": .dpdPoland
            case "DPD_RO": .dpdRo
            case "DPD_RU": .dpdRu
            case "DPEX": .dpex
            case "DPE_EXPRESS": .dpeExpress
            case "DPE_SOUTH_AFRC": .dpeSouthAfrc
            case "DSV": .dsv
            case "DTDC_AU": .dtdcAu
            case "DTDC_EXPRESS": .dtdcExpress
            case "DTDC_IN": .dtdcIn
            case "DTD_EXPR": .dtdExpr
            case "DX_SFTP": .dxSftp
            case "DYLT": .dylt
            case "DYNALOGIC": .dynalogic
            case "EASY_MAIL": .easyMail
            case "ECEXPRESS": .ecexpress
            case "ECHO": .echo
            case "ECMS": .ecms
            case "ECOSCOOTING": .ecoscooting
            case "EFEX": .efex
            case "EFS": .efs
            case "EKART": .ekart
            case "ELIAN_POST": .elianPost
            case "EMPS_CN": .empsCn
            case "ENDEAVOUR_DELIVERY": .endeavourDelivery
            case "ENVIALIA_REFERENCE": .envialiaReference
            case "EPARCEL_KR": .eparcelKr
            case "EPST_GLBL": .epstGlbl
            case "EP_BOX": .epBox
            case "ESHIPPING": .eshipping
            case "ESP_ASM": .espAsm
            case "ESP_ENVIALIA": .espEnvialia
            case "ESP_MRW": .espMrw
            case "ESP_NACEX": .espNacex
            case "ESP_PACKLINK": .espPacklink
            case "ESP_REDUR": .espRedur
            case "ETOMARS": .etomars
            case "ETOTAL": .etotal
            case "ETS_EXPRESS": .etsExpress
            case "EU_FLEET_SOLUTIONS": .euFleetSolutions
            case "EU_IMX": .euImx
            case "EXPRESSSALE": .expresssale
            case "FARGOOD": .fargood
            case "FAR_INTERNATIONAL": .farInternational
            case "FASTRACK": .fastrack
            case "FASTRK_SERV": .fastrkServ
            case "FASTWAY_IR": .fastwayIr
            case "FASTWAY_NZ": .fastwayNz
            case "FDSEXPRESS": .fdsexpress
            case "FEDEX": .fedex
            case "FEDEX_CROSSBORDER": .fedexCrossborder
            case "FEDEX_FR": .fedexFr
            case "FEDEX_INTL_MLSERV": .fedexIntlMlserv
            case "FEDEX_POLAND": .fedexPoland
            case "FEDEX_UK": .fedexUk
            case "FETCHR_WEBHOOK": .fetchrWebhook
            case "FIEGE": .fiege
            case "FIEGE_NL": .fiegeNl
            case "FIRSTMILE": .firstmile
            case "FLASHEXPRESS": .flashexpress
            case "FMX": .fmx
            case "FONSEN": .fonsen
            case "FORRUN": .forrun
            case "FREIGHTQUOTE": .freightquote
            case "FRETERAPIDO": .freterapido
            case "FR_BERT": .frBert
            case "FR_COLIS": .frColis
            case "FR_EXAPAQ": .frExapaq
            case "FR_GEODIS": .frGeodis
            case "FR_GLS": .frGls
            case "FULFILLA": .fulfilla
            case "FULFILLME": .fulfillme
            case "FURDECO": .furdeco
            case "GAC": .gac
            case "GANGBAO": .gangbao
            case "GBA": .gba
            case "GBS_BROKER": .gbsBroker
            case "GB_APC": .gbApc
            case "GB_ARROW": .gbArrow
            case "GB_NORSK": .gbNorsk
            case "GB_PANTHER": .gbPanther
            case "GB_TUFFNELLS": .gbTuffnells
            case "GEIS": .geis
            case "GEL_EXPRESS": .gelExpress
            case "GEMWORLDWIDE": .gemworldwide
            case "GENERAL_OVERNIGHT": .generalOvernight
            case "GENIKI_GR": .genikiGr
            case "GEODIS_ESPACE": .geodisEspace
            case "GESWL": .geswl
            case "GIAO_HANG": .giaoHang
            case "GIO_EXPRESS": .gioExpress
            case "GLOBALTRANZ": .globaltranz
            case "GLOBAL_ABF": .globalAbf
            case "GLOBAL_ESTES": .globalEstes
            case "GLOBAL_EXPRESS": .globalExpress
            case "GLOBAL_IPARCEL": .globalIparcel
            case "GLOBAL_TNT": .globalTnt
            case "GLOBAVEND": .globavend
            case "GLS_CROTIA": .glsCrotia
            case "GLS_CZ": .glsCz
            case "GLS_IT": .glsIt
            case "GLS_ITALY": .glsItaly
            case "GLS_SLOV": .glsSlov
            case "GLS_SLOVEN": .glsSloven
            case "GOGLOBALPOST": .goglobalpost
            case "GOJEK": .gojek
            case "GRAB_WEBHOOK": .grabWebhook
            case "GRUPO": .grupo
            case "GR_ELTA": .grElta
            case "GSI_EXPRESS": .gsiExpress
            case "GSO": .gso
            case "HAPPY2POINT": .happy2point
            case "HCT_LOGISTICS": .hctLogistics
            case "HDB": .hdb
            case "HDB_BOX": .hdbBox
            case "HELLMANN": .hellmann
            case "HELTHJEM": .helthjem
            case "HEPPNER": .heppner
            case "HEPPNER_FR": .heppnerFr
            case "HERMES": .hermes
            case "HERMES_2MANN_HANDLING": .hermes2MannHandling
            case "HERMES_DE": .hermesDe
            case "HH_EXP": .hhExp
            case "HIPSHIPPER": .hipshipper
            case "HKD": .hkd
            case "HK_FLYT_EXPRESS": .hkFlytExpress
            case "HK_FOUR_PX_EXPRESS": .hkFourPxExpress
            case "HK_POST": .hkPost
            case "HK_TGX": .hkTgx
            case "HOLISOL": .holisol
            case "HOME_DELIVERY_SOLUTIONS": .homeDeliverySolutions
            case "HOUNDEXPRESS": .houndexpress
            case "HRPARCEL": .hrparcel
            case "HRV_HRVATSKA": .hrvHrvatska
            case "HUAHAN_EXPRESS": .huahanExpress
            case "HUNTER_EXPRESS": .hunterExpress
            case "HUODULL": .huodull
            case "HX_EXPRESS": .hxExpress
            case "IBEONE": .ibeone
            case "ICUMULUS": .icumulus
            case "IDEXPRESS": .idexpress
            case "IDN_JNE": .idnJne
            case "IDN_LION_PARCEL": .idnLionParcel
            case "IDN_PANDU": .idnPandu
            case "IML": .iml
            case "INDOPAKET": .indopaket
            case "IND_BLUEDART": .indBluedart
            case "IND_DELHIVERY": .indDelhivery
            case "IND_DELIVREE": .indDelivree
            case "IND_DOTZOT": .indDotzot
            case "IND_ECOM": .indEcom
            case "IND_FIRSTFLIGHT": .indFirstflight
            case "IND_GATI": .indGati
            case "IND_GOJAVAS": .indGojavas
            case "IND_PROFESSIONAL_COURIERS": .indProfessionalCouriers
            case "IND_SAFEEXPRESS": .indSafeexpress
            case "IND_XPRESSBEES": .indXpressbees
            case "INPOST_PACZKOMATY": .inpostPaczkomaty
            case "INTEGRA2_FTP": .integra2Ftp
            case "INTELIPOST": .intelipost
            case "INTEL_VALLEY": .intelValley
            case "INTERPARCEL_AU": .interparcelAu
            case "INTERPARCEL_NZ": .interparcelNz
            case "INTERPARCEL_UK": .interparcelUk
            case "INTEXPRESS": .intexpress
            case "ISRAEL_POST": .israelPost
            case "ISR_POST_DOMESTIC": .isrPostDomestic
            case "IT_DHL_ECOMMERCE": .itDhlEcommerce
            case "IT_FERCAM": .itFercam
            case "IT_NEXIVE": .itNexive
            case "IT_POSTE_ITALIA": .itPosteItalia
            case "IT_TNT": .itTnt
            case "IVOY_WEBHOOK": .ivoyWebhook
            case "I_DIKA": .iDika
            case "JANCO": .janco
            case "JANIO": .janio
            case "JERSEY_POST": .jerseyPost
            case "JET_SHIP": .jetShip
            case "JINDOUYUN": .jindouyun
            case "JINSUNG": .jinsung
            case "JOCOM": .jocom
            case "JOOM_LOGIS": .joomLogis
            case "JOYING_BOX": .joyingBox
            case "JPN_JAPAN_POST": .jpnJapanPost
            case "JPN_SAGAWA": .jpnSagawa
            case "JP_KURO_NEKO_YAMATO_UNYUU": .jpKuroNekoYamatoUnyuu
            case "JS_EXPRESS": .jsExpress
            case "JTEXPRESS": .jtexpress
            case "JTEXPRESS_VN": .jtexpressVn
            case "JX": .jx
            case "J_NET": .jNet
            case "K1_EXPRESS": .k1Express
            case "KANGAROO_MY": .kangarooMy
            case "KEC": .kec
            case "KERRYTJ": .kerrytj
            case "KERRYTTC_VN": .kerryttcVn
            case "KERRY_ECOMMERCE": .kerryEcommerce
            case "KGMHUB": .kgmhub
            case "KHM_CAMBODIA_POST": .khmCambodiaPost
            case "KOR_ECARGO": .korEcargo
            case "KPOST": .kpost
            case "KR_KOREA_POST": .krKoreaPost
            case "KUEHNE": .kuehne
            case "KURASI": .kurasi
            case "KWE_GLOBAL": .kweGlobal
            case "KWT": .kwt
            case "KYUNGDONG_PARCEL": .kyungdongParcel
            case "KY_EXPRESS": .kyExpress
            case "LALAMOVE": .lalamove
            case "LANDMARK_GLOBAL": .landmarkGlobal
            case "LANDMARK_GLOBAL_REFERENCE": .landmarkGlobalReference
            case "LATVIJAS_PASTS": .latvijasPasts
            case "LA_POSTE_SUIVI": .laPosteSuivi
            case "LBCEXPRESS_FTP": .lbcexpressFtp
            case "LEADER": .leader
            case "LEGION_EXPRESS": .legionExpress
            case "LEXSHIP": .lexship
            case "LHT_EXPRESS": .lhtExpress
            case "LICCARDI_EXPRESS": .liccardiExpress
            case "LIEFERY": .liefery
            case "LINE": .line
            case "LINKBRIDGE": .linkbridge
            case "LOCUS_WEBHOOK": .locusWebhook
            case "LOGISTERS": .logisters
            case "LOGISTICSWORLDWIDE_HK": .logisticsworldwideHk
            case "LOGISTIKA": .logistika
            case "LOGISTYX_TRANSGROUP": .logistyxTransgroup
            case "LONESTAR": .lonestar
            case "LOOMIS_EXPRESS": .loomisExpress
            case "LOTTE": .lotte
            case "LTIANEXP": .ltianexp
            case "LTL": .ltl
            case "LTU_LIETUVOS": .ltuLietuvos
            case "MAGYAR_HU": .magyarHu
            case "MAILAMERICAS": .mailamericas
            case "MAILPLUS_JPN": .mailplusJpn
            case "MAIL_PLUS": .mailPlus
            case "MAINFREIGHT": .mainfreight
            case "MAINWAY": .mainway
            case "MATDESPATCH": .matdespatch
            case "MATKAHUOLTO": .matkahuolto
            case "MBW": .mbw
            case "MEX_AEROFLASH": .mexAeroflash
            case "MEX_ESTAFETA": .mexEstafeta
            case "MEX_REDPACK": .mexRedpack
            case "MEX_SENDA": .mexSenda
            case "MGLOBAL": .mglobal
            case "MIKROPAKKET": .mikropakket
            case "MIKROPAKKET_BE": .mikropakketBe
            case "MILKMAN": .milkman
            case "MORE_LINK": .moreLink
            case "MORNING_EXPRESS": .morningExpress
            case "MRW_FTP": .mrwFtp
            case "MXE": .mxe
            case "MX_CARGO": .mxCargo
            case "MYHERMES": .myhermes
            case "MYS_AIRPAK": .mysAirpak
            case "MYS_EMS": .mysEms
            case "MYS_GDEX": .mysGdex
            case "MYS_MYPOST_ONLINE": .mysMypostOnline
            case "MYS_MYS_POST": .mysMysPost
            case "MYS_SKYNET": .mysSkynet
            case "M_XPRESS": .mXpress
            case "NACEX": .nacex
            case "NACEX_ES": .nacexEs
            case "NANJINGWOYUAN": .nanjingwoyuan
            case "NATIONAL_SAMEDAY": .nationalSameday
            case "NATIONEX": .nationex
            case "NATIONWIDE_MY": .nationwideMy
            case "NEWAY": .neway
            case "NEWEGGEXPRESS": .neweggexpress
            case "NEWGISTICS": .newgistics
            case "NEWZEALAND_COURIERS": .newzealandCouriers
            case "NG_COURIERPLUS": .ngCourierplus
            case "NHANS_SOLUTIONS": .nhansSolutions
            case "NIM_EXPRESS": .nimExpress
            case "NINJAVAN_MY": .ninjavanMy
            case "NINJAVAN_SG": .ninjavanSg
            case "NINJAVAN_THAI": .ninjavanThai
            case "NINJAVAN_WB": .ninjavanWb
            case "NIPOST_NG": .nipostNg
            case "NLD_DHL": .nldDhl
            case "NLD_GLS": .nldGls
            case "NLD_POSTNL": .nldPostnl
            case "NLD_TRANSMISSION": .nldTransmission
            case "NOVA_POSHTA": .novaPoshta
            case "NOVA_POSHTA_INT": .novaPoshtaInt
            case "NOX_NACHTEXPRESS": .noxNachtexpress
            case "NOX_NIGHT_TIME_EXPRESS": .noxNightTimeExpress
            case "NTLOGISTICS_VN": .ntlogisticsVn
            case "NZ_COURIER_POST": .nzCourierPost
            case "NZ_NZ_POST": .nzNzPost
            case "OCS": .ocs
            case "OCS_WORLDWIDE": .ocsWorldwide
            case "OKAYPARCEL": .okayparcel
            case "OMNIPARCEL": .omniparcel
            case "OMNIVA": .omniva
            case "ONECLICK": .oneclick
            case "ONEWORLDEXPRESS": .oneworldexpress
            case "ORANGE_DS": .orangeDs
            case "OSM_WORLDWIDE": .osmWorldwide
            case "OVERSE_EXP": .overseExp
            case "P2P_TRC": .p2pTrc
            case "PAACK_WEBHOOK": .paackWebhook
            case "PADTF": .padtf
            case "PAGO": .pago
            case "PALEXPRESS": .palexpress
            case "PALLETWAYS": .palletways
            case "PALLET_NETWORK": .palletNetwork
            case "PANTHER_REFERENCE": .pantherReference
            case "PAN_ASIA": .panAsia
            case "PAPERFLY": .paperfly
            case "PAPER_EXPRESS": .paperExpress
            case "PAQUETEXPRESS": .paquetexpress
            case "PARCEL2GO": .parcel2go
            case "PARCELINKLOGISTICS": .parcelinklogistics
            case "PARCELLED_IN": .parcelledIn
            case "PARCELONE": .parcelone
            case "PARCELPAL_WEBHOOK": .parcelpalWebhook
            case "PARCELPOINT": .parcelpoint
            case "PARCELPOST_SG": .parcelpostSg
            case "PARCEL_2_POST": .parcel2Post
            case "PARKNPARCEL": .parknparcel
            case "PCFCORP": .pcfcorp
            case "PFCEXPRESS": .pfcexpress
            case "PFLOGISTICS": .pflogistics
            case "PHL_AIR21": .phlAir21
            case "PHL_AIRSPEED": .phlAirspeed
            case "PHL_JAMEXPRESS": .phlJamexpress
            case "PICKRR": .pickrr
            case "PICKUP": .pickup
            case "PICKUPP_MYS": .pickuppMys
            case "PICKUPP_SGP": .pickuppSgp
            case "PILOT_FREIGHT": .pilotFreight
            case "PIL_LOGISTICS": .pilLogistics
            case "PITNEY_BOWES": .pitneyBowes
            case "PITTOHIO": .pittohio
            case "PIXSELL": .pixsell
            case "PLANZER": .planzer
            case "PLUS_LOG_UK": .plusLogUk
            case "PL_POCZTA_POLSKA": .plPocztaPolska
            case "POL_SIODEMKA": .polSiodemka
            case "PONY_EXPRESS": .ponyExpress
            case "POSTA_PLUS": .postaPlus
            case "POSTA_RO": .postaRo
            case "POSTA_UKR": .postaUkr
            case "POSTEN_NORGE": .postenNorge
            case "POSTI": .posti
            case "POSTNL_INTL_3S": .postnlIntl3S
            case "POSTNL_INT_3_S": .postnlInt3S
            case "POSTNORD_LOGISTICS": .postnordLogistics
            case "POSTNORD_LOGISTICS_DK": .postnordLogisticsDk
            case "POSTUR_IS": .posturIs
            case "POST_SERBIA": .postSerbia
            case "POST_SLOVENIA": .postSlovenia
            case "PRESIDENT_TRANS": .presidentTrans
            case "PRESSIODE": .pressiode
            case "PRIMAMULTICIPTA": .primamulticipta
            case "PROMEDDELIVERY": .promeddelivery
            case "PRT_CHRONOPOST": .prtChronopost
            case "PRT_CTT": .prtCtt
            case "PRT_INT_SEUR": .prtIntSeur
            case "PRT_SEUR": .prtSeur
            case "PTS": .pts
            case "PTT_POST": .pttPost
            case "QUANTIUM": .quantium
            case "QWINTRY": .qwintry
            case "RABEN_GROUP": .rabenGroup
            case "RAF_PH": .rafPh
            case "RAIDEREX": .raiderex
            case "RAM": .ram
            case "RCL": .rcl
            case "RINCOS": .rincos
            case "RL_US": .rlUs
            case "ROADBULL": .roadbull
            case "ROADRUNNER_FREIGHT": .roadrunnerFreight
            case "ROCKET_PARCEL": .rocketParcel
            case "ROUTIFIC_WEBHOOK": .routificWebhook
            case "ROYAL_MAIL": .royalMail
            case "RPD2MAN": .rpd2man
            case "RPX": .rpx
            case "RPXLOGISTICS": .rpxlogistics
            case "RPX_ID": .rpxId
            case "RUSSIAN_POST": .russianPost
            case "RUSTON": .ruston
            case "RZYEXPRESS": .rzyexpress
            case "SAIA_FREIGHT": .saiaFreight
            case "SAILPOST": .sailpost
            case "SAP_EXPRESS": .sapExpress
            case "SAU_SAUDI_POST": .sauSaudiPost
            case "SCUDEX_EXPRESS": .scudexExpress
            case "SDA_IT": .sdaIt
            case "SDH_SCM": .sdhScm
            case "SEFL": .sefl
            case "SEINO": .seino
            case "SEKOLOGISTICS": .sekologistics
            case "SEKO_SFTP": .sekoSftp
            case "SENDING": .sending
            case "SENDIT": .sendit
            case "SENDLE": .sendle
            case "SEUR_ES": .seurEs
            case "SEUR_SP_API": .seurSpApi
            case "SFB2C": .sfb2c
            case "SFCSERVICE": .sfcservice
            case "SFC_LOGISTICS": .sfcLogistics
            case "SFPLUS_WEBHOOK": .sfplusWebhook
            case "SF_EX": .sfEx
            case "SG_DETRACK": .sgDetrack
            case "SG_QXPRESS": .sgQxpress
            case "SG_SG_POST": .sgSgPost
            case "SG_SPEEDPOST": .sgSpeedpost
            case "SG_TAQBIN": .sgTaqbin
            case "SHENZHEN": .shenzhen
            case "SHIPENTEGRA": .shipentegra
            case "SHIPPIT": .shippit
            case "SHIPTER": .shipter
            case "SHIPTOR": .shiptor
            case "SHIP_GATE": .shipGate
            case "SHIP_IT_ASIA": .shipItAsia
            case "SHOPFANS": .shopfans
            case "SHREENANDANCOURIER": .shreenandancourier
            case "SHREETIRUPATI": .shreetirupati
            case "SHREE_ANJANI_COURIER": .shreeAnjaniCourier
            case "SHREE_MARUTI": .shreeMaruti
            case "SIMPLYPOST": .simplypost
            case "SINOTRANS": .sinotrans
            case "SIN_GLBL": .sinGlbl
            case "SKYBOX": .skybox
            case "SKYNET_UAE": .skynetUae
            case "SKYNET_UK": .skynetUk
            case "SKYNET_WORLDWIDE": .skynetWorldwide
            case "SKYNET_ZA": .skynetZa
            case "SKY_POSTAL": .skyPostal
            case "SK_POSTA": .skPosta
            case "SMG_EXPRESS": .smgExpress
            case "SMOOTH": .smooth
            case "SMSA_EXPRESS": .smsaExpress
            case "SONICTL": .sonictl
            case "SOUTH_AFRICAN_POST_OFFICE": .southAfricanPostOffice
            case "SPEEDCOURIERS_GR": .speedcouriersGr
            case "SPEEDEE": .speedee
            case "SPEEDEXCOURIER": .speedexcourier
            case "SPOTON": .spoton
            case "SPRING_GDS": .springGds
            case "SRE_KOREA": .sreKorea
            case "STALLIONEXPRESS": .stallionexpress
            case "STARKEN": .starken
            case "STAR_TRACK_EXPRESS": .starTrackExpress
            case "STAR_TRACK_NEXT_FLIGHT": .starTrackNextFlight
            case "STEPFORWARDFS": .stepforwardfs
            case "STONE3PL": .stone3pl
            case "STRECK_TRANSPORT": .streckTransport
            case "SUTTON": .sutton
            case "SWE_POSTNORD": .swePostnord
            case "SWISHIP_DE": .swishipDe
            case "SWISS_POST_FTP": .swissPostFtp
            case "SYPOST": .sypost
            case "SZENDEX": .szendex
            case "TAQBIN_HK": .taqbinHk
            case "TAQBIN_MY": .taqbinMy
            case "TARRIVE": .tarrive
            case "TAZMANIAN_FREIGHT": .tazmanianFreight
            case "TCK_EXPRESS": .tckExpress
            case "TCS": .tcs
            case "TFM": .tfm
            case "TFORCE_FINALMILE": .tforceFinalmile
            case "THABIT_LOGISTICS": .thabitLogistics
            case "THA_DYNAMIC_LOGISTICS": .thaDynamicLogistics
            case "THA_KERRY": .thaKerry
            case "THA_THAILAND_POST": .thaThailandPost
            case "THECOURIERGUY": .thecourierguy
            case "THEDELIVERYGROUP": .thedeliverygroup
            case "THENILE_WEBHOOK": .thenileWebhook
            case "TIGFREIGHT": .tigfreight
            case "TIKI_ID": .tikiId
            case "TIPSA": .tipsa
            case "TNT": .tnt
            case "TNT_CLICK_IT": .tntClickIt
            case "TNT_FR": .tntFr
            case "TNT_NL": .tntNl
            case "TNT_REFR": .tntRefr
            case "TNT_UK": .tntUk
            case "TNT_UK_REFR": .tntUkRefr
            case "TOLL": .toll
            case "TOLL_NZ": .tollNz
            case "TOLOS": .tolos
            case "TOPHATTEREXPRESS": .tophatterexpress
            case "TOPYOU": .topyou
            case "TOTAL_EXPRESS": .totalExpress
            case "TOURLINE": .tourline
            case "TRACKON": .trackon
            case "TRANS_KARGO": .transKargo
            case "TRUMPCARD": .trumpcard
            case "TRUNKRS_WEBHOOK": .trunkrsWebhook
            case "TUFFNELLS_REFERENCE": .tuffnellsReference
            case "TWO_GO": .twoGo
            case "TW_TAIWAN_POST": .twTaiwanPost
            case "UBI_LOGISTICS": .ubiLogistics
            case "UC_EXPRE": .ucExpre
            case "UDS": .uds
            case "UK_COLLECTPLUS": .ukCollectplus
            case "UK_DPD": .ukDpd
            case "UK_NIGHTLINE": .ukNightline
            case "UK_PARCELFORCE": .ukParcelforce
            case "UK_UK_MAIL": .ukUkMail
            case "UK_XDP": .ukXdp
            case "UK_YODEL": .ukYodel
            case "UPS": .ups
            case "UPS_FREIGHT": .upsFreight
            case "UPS_MAIL_INNOVATIONS": .upsMailInnovations
            case "UPS_REFERENCE": .upsReference
            case "USF_REDDAWAY": .usfReddaway
            case "USHIP": .uship
            case "USPS": .usps
            case "US_GLOBEGISTICS": .usGlobegistics
            case "US_LASERSHIP": .usLasership
            case "US_OLD_DOMINION": .usOldDominion
            case "US_ONTRAC": .usOntrac
            case "US_YRC": .usYrc
            case "VAMOX": .vamox
            case "VENIPAK": .venipak
            case "VIAEUROPE": .viaeurope
            case "VIA_EXPRESS": .viaExpress
            case "VIRTRANSPORT": .virtransport
            case "VIWO": .viwo
            case "VNM_VIETNAM_POST": .vnmVietnamPost
            case "VNM_VIETTELPOST": .vnmViettelpost
            case "WAHANA_ID": .wahanaId
            case "WANBEXPRESS": .wanbexpress
            case "WEASHIP": .weaship
            case "WEPOST": .wepost
            case "WESTBANK_COURIER": .westbankCourier
            case "WESTGATE_GL": .westgateGl
            case "WHISTL": .whistl
            case "WINIT": .winit
            case "WISELOADS": .wiseloads
            case "WISE_EXPRESS": .wiseExpress
            case "WIZMO": .wizmo
            case "WMG": .wmg
            case "WNDIRECT": .wndirect
            case "WYNGS": .wyngs
            case "XDE_WEBHOOK": .xdeWebhook
            case "XDP_UK_REFERENCE": .xdpUkReference
            case "XL_EXPRESS": .xlExpress
            case "XPERT_DELIVERY": .xpertDelivery
            case "XPOST": .xpost
            case "XPO_LOGISTICS": .xpoLogistics
            case "XPRESSEN_DK": .xpressenDk
            case "XQ_EXPRESS": .xqExpress
            case "YAKIT": .yakit
            case "YANWEN": .yanwen
            case "YDH_EXPRESS": .ydhExpress
            case "YINGNUO_LOGISTICS": .yingnuoLogistics
            case "YODEL_DIR": .yodelDir
            case "YODEL_INTNL": .yodelIntnl
            case "YTO": .yto
            case "YUNEXPRESS": .yunexpress
            case "YURTICI_KARGO": .yurticiKargo
            case "YUSEN": .yusen
            case "ZAJIL_EXPRESS": .zajilExpress
            case "ZA_COURIERIT": .zaCourierit
            case "ZA_FASTWAY": .zaFastway
            case "ZA_SPECIALISED_FREIGHT": .zaSpecialisedFreight
            case "ZEEK_2_DOOR": .zeek2Door
            case "ZELERIS": .zeleris
            case "ZEPTO_EXPRESS": .zeptoExpress
            case "ZES_EXPRESS": .zesExpress
            case "ZIINGFINALMILE": .ziingfinalmile
            case "ZINC": .zinc
            case "ZJS_EXPRESS": .zjsExpress
            case "ZTO_EXPRESS": .ztoExpress
            case "ZYLLEM": .zyllem
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._2Ebox: "2EBOX"
        case ._360Lion: "360LION"
        case ._3Jmslogistics: "3JMSLOGISTICS"
        case ._472: "4_72"
        case ._6Ls: "6LS"
        case .a1post: "A1POST"
        case .aaaCooper: "AAA_COOPER"
        case .abcustom: "ABCUSTOM"
        case .abxexpressMy: "ABXEXPRESS_MY"
        case .acommmerce: "ACOMMMERCE"
        case .acsworldwide: "ACSWORLDWIDE"
        case .acsGr: "ACS_GR"
        case .aderonline: "ADERONLINE"
        case .adicional: "ADICIONAL"
        case .adsone: "ADSONE"
        case .aduiepyle: "ADUIEPYLE"
        case .aeronet: "AERONET"
        case .aex: "AEX"
        case .afllogFtp: "AFLLOG_FTP"
        case .agility: "AGILITY"
        case .airmeeWebhook: "AIRMEE_WEBHOOK"
        case .airCanadaGlobal: "AIR_CANADA_GLOBAL"
        case .alfatrex: "ALFATREX"
        case .alliedexpress: "ALLIEDEXPRESS"
        case .alljoy: "ALLJOY"
        case .alphafast: "ALPHAFAST"
        case .alwaysExpress: "ALWAYS_EXPRESS"
        case .amazon: "AMAZON"
        case .amazonFbaSwiship: "AMAZON_FBA_SWISHIP"
        case .amazonShipMcf: "AMAZON_SHIP_MCF"
        case .amstan: "AMSTAN"
        case .amsGrp: "AMS_GRP"
        case .andreani: "ANDREANI"
        case .anicamBox: "ANICAM_BOX"
        case .anjun: "ANJUN"
        case .anserx: "ANSERX"
        case .anPost: "AN_POST"
        case .aoCourier: "AO_COURIER"
        case .aoDeutschland: "AO_DEUTSCHLAND"
        case .apcOvernight: "APC_OVERNIGHT"
        case .apcOvernightConnum: "APC_OVERNIGHT_CONNUM"
        case .apg: "APG"
        case .aprisaexpress: "APRISAEXPRESS"
        case .aquiline: "AQUILINE"
        case .aramex: "ARAMEX"
        case .aramexAu: "ARAMEX_AU"
        case .arcoSpedizioni: "ARCO_SPEDIZIONI"
        case .areEmiratesPost: "ARE_EMIRATES_POST"
        case .argOca: "ARG_OCA"
        case .arkLogistics: "ARK_LOGISTICS"
        case .ase: "ASE"
        case .asendiaHk: "ASENDIA_HK"
        case .asendiaUk: "ASENDIA_UK"
        case .asendiaUsa: "ASENDIA_USA"
        case .asigna: "ASIGNA"
        case .aupostCn: "AUPOST_CN"
        case .austrianPostExpress: "AUSTRIAN_POST_EXPRESS"
        case .ausStartrack: "AUS_STARTRACK"
        case .ausToll: "AUS_TOLL"
        case .auAustrianPost: "AU_AUSTRIAN_POST"
        case .auAuPost: "AU_AU_POST"
        case .auTnt: "AU_TNT"
        case .averitt: "AVERITT"
        case .belDhl: "BEL_DHL"
        case .belRs: "BEL_RS"
        case .bestwayparcel: "BESTWAYPARCEL"
        case .beBpost: "BE_BPOST"
        case .beKiala: "BE_KIALA"
        case .bgBulgarianPost: "BG_BULGARIAN_POST"
        case .bhPosta: "BH_POSTA"
        case .bhWorldwide: "BH_WORLDWIDE"
        case .birdsystem: "BIRDSYSTEM"
        case .bjshomedelivery: "BJSHOMEDELIVERY"
        case .blinklastmile: "BLINKLASTMILE"
        case .blrBelpost: "BLR_BELPOST"
        case .bluecare: "BLUECARE"
        case .bluestar: "BLUESTAR"
        case .bluex: "BLUEX"
        case .bneed: "BNEED"
        case .bombinoexp: "BOMBINOEXP"
        case .bond: "BOND"
        case .bondscouriers: "BONDSCOURIERS"
        case .borderexpress: "BORDEREXPRESS"
        case .boxBerry: "BOX_BERRY"
        case .bpostInt: "BPOST_INT"
        case .braCorreios: "BRA_CORREIOS"
        case .bring: "BRING"
        case .brouwerTransport: "BROUWER_TRANSPORT"
        case .brtIt: "BRT_IT"
        case .brtItParcelid: "BRT_IT_PARCELID"
        case .brtItSenderRef: "BRT_IT_SENDER_REF"
        case .budbeeWebhook: "BUDBEE_WEBHOOK"
        case .buylogic: "BUYLOGIC"
        case .bTwoCEurope: "B_TWO_C_EUROPE"
        case .caeDelivers: "CAE_DELIVERS"
        case .cainiao: "CAINIAO"
        case .caribou: "CARIBOU"
        case .carriers: "CARRIERS"
        case .carryFlap: "CARRY_FLAP"
        case .caCanadaPost: "CA_CANADA_POST"
        case .caCanpar: "CA_CANPAR"
        case .caGreyhound: "CA_GREYHOUND"
        case .caPurolator: "CA_PUROLATOR"
        case .cblLogistica: "CBL_LOGISTICA"
        case .cdek: "CDEK"
        case .cdekTr: "CDEK_TR"
        case .celeritas: "CELERITAS"
        case .celloSquare: "CELLO_SQUARE"
        case .ceskaCz: "CESKA_CZ"
        case .ceva: "CEVA"
        case .cflLogistics: "CFL_LOGISTICS"
        case .cgsExpress: "CGS_EXPRESS"
        case .championLogistics: "CHAMPION_LOGISTICS"
        case .chitchats: "CHITCHATS"
        case .choirExp: "CHOIR_EXP"
        case .chrobinson: "CHROBINSON"
        case .chronopostFr: "CHRONOPOST_FR"
        case .chukou1: "CHUKOU1"
        case .chSwissPostPriority: "CH_SWISS_POST_PRIORITY"
        case .citylinkMy: "CITYLINK_MY"
        case .cjpacket: "CJPACKET"
        case .cjCentury: "CJ_CENTURY"
        case .cjGls: "CJ_GLS"
        case .cjHkInternational: "CJ_HK_INTERNATIONAL"
        case .cjIntMy: "CJ_INT_MY"
        case .cjKr: "CJ_KR"
        case .cjLogistics: "CJ_LOGISTICS"
        case .cjTh: "CJ_TH"
        case .clevyLinks: "CLEVY_LINKS"
        case .cleLogistics: "CLE_LOGISTICS"
        case .cloudwishAsia: "CLOUDWISH_ASIA"
        case .cndexpress: "CNDEXPRESS"
        case .cnexps: "CNEXPS"
        case .cnwangtong: "CNWANGTONG"
        case .cn17Post: "CN_17POST"
        case .cnBestexpress: "CN_BESTEXPRESS"
        case .cnBoxc: "CN_BOXC"
        case .cnChinaPostEms: "CN_CHINA_POST_EMS"
        case .cnDpex: "CN_DPEX"
        case .cnEms: "CN_EMS"
        case .cnEquick: "CN_EQUICK"
        case .cnJcex: "CN_JCEX"
        case .cnPaypalPackage: "CN_PAYPAL_PACKAGE"
        case .cnPost56: "CN_POST56"
        case .cnSfExpress: "CN_SF_EXPRESS"
        case .cnSto: "CN_STO"
        case .cnWedo: "CN_WEDO"
        case .cnWishpost: "CN_WISHPOST"
        case .cnYunda: "CN_YUNDA"
        case .colisPrive: "COLIS_PRIVE"
        case .collectco: "COLLECTCO"
        case .collivery: "COLLIVERY"
        case .cometTech: "COMET_TECH"
        case .continental: "CONTINENTAL"
        case .conWay: "CON_WAY"
        case .coordinadora: "COORDINADORA"
        case .copaCourier: "COPA_COURIER"
        case .cope: "COPE"
        case .corporatecouriersWebhook: "CORPORATECOURIERS_WEBHOOK"
        case .correosDeMexico: "CORREOS_DE_MEXICO"
        case .correosEs: "CORREOS_ES"
        case .correosExpress: "CORREOS_EXPRESS"
        case .correoUy: "CORREO_UY"
        case .costmeticsnow: "COSTMETICSNOW"
        case .courantPlus: "COURANT_PLUS"
        case .courex: "COUREX"
        case .couriersPlease: "COURIERS_PLEASE"
        case .cpacket: "CPACKET"
        case .cpex: "CPEX"
        case .croshot: "CROSHOT"
        case .cse: "CSE"
        case .ctcExpress: "CTC_EXPRESS"
        case .cubyn: "CUBYN"
        case .cuckooexpress: "CUCKOOEXPRESS"
        case .cyprusPostCyp: "CYPRUS_POST_CYP"
        case .daiglobaltrack: "DAIGLOBALTRACK"
        case .dajin: "DAJIN"
        case .danskeFragt: "DANSKE_FRAGT"
        case .dawnWing: "DAWN_WING"
        case .daytonFreight: "DAYTON_FREIGHT"
        case .dbschenkerB2b: "DBSCHENKER_B2B"
        case .dbschenkerSe: "DBSCHENKER_SE"
        case .dbschenkerSv: "DBSCHENKER_SV"
        case .ddexpress: "DDEXPRESS"
        case .dealersend: "DEALERSEND"
        case .deliveryontime: "DELIVERYONTIME"
        case .delnext: "DELNEXT"
        case .deltecUk: "DELTEC_UK"
        case .demandship: "DEMANDSHIP"
        case .descartes: "DESCARTES"
        case .designertransportWebhook: "DESIGNERTRANSPORT_WEBHOOK"
        case .destiny: "DESTINY"
        case .dexI: "DEX_I"
        case .deAsendia: "DE_ASENDIA"
        case .deDeutsche: "DE_DEUTSCHE"
        case .deDeutschePostDhlWithinEuropeTracknet: "DE_DEUTSCHE_POST_DHL_WITHIN_EUROPE_TRACKNET"
        case .deDhlExpress: "DE_DHL_EXPRESS"
        case .deDpdDelistrack: "DE_DPD_DELISTRACK"
        case .deGls: "DE_GLS"
        case .dhl: "DHL"
        case .dhlActiveTracing: "DHL_ACTIVE_TRACING"
        case .dhlAu: "DHL_AU"
        case .dhlBenelux: "DHL_BENELUX"
        case .dhlEcomerceAsa: "DHL_ECOMERCE_ASA"
        case .dhlEs: "DHL_ES"
        case .dhlFr: "DHL_FR"
        case .dhlFreight: "DHL_FREIGHT"
        case .dhlGlobalMailAsia: "DHL_GLOBAL_MAIL_ASIA"
        case .dhlHk: "DHL_HK"
        case .dhlJp: "DHL_JP"
        case .dhlParcelEs: "DHL_PARCEL_ES"
        case .dhlParcelNl: "DHL_PARCEL_NL"
        case .dhlParcelRu: "DHL_PARCEL_RU"
        case .dhlPl: "DHL_PL"
        case .dhlRefr: "DHL_REFR"
        case .dhlSg: "DHL_SG"
        case .dhlSupplyChain: "DHL_SUPPLY_CHAIN"
        case .dhlUk: "DHL_UK"
        case .diamondEurogistics: "DIAMOND_EUROGISTICS"
        case .dicom: "DICOM"
        case .didadi: "DIDADI"
        case .dimerco: "DIMERCO"
        case .directcouriers: "DIRECTCOURIERS"
        case .directlog: "DIRECTLOG"
        case .directparcels: "DIRECTPARCELS"
        case .dmmNetwork: "DMM_NETWORK"
        case .dmsMatrix: "DMS_MATRIX"
        case .dobropost: "DOBROPOST"
        case .doora: "DOORA"
        case .doordashWebhook: "DOORDASH_WEBHOOK"
        case .dpd: "DPD"
        case .dpdDelistrack: "DPD_DELISTRACK"
        case .dpdFr: "DPD_FR"
        case .dpdHgry: "DPD_HGRY"
        case .dpdHk: "DPD_HK"
        case .dpdIr: "DPD_IR"
        case .dpdLocal: "DPD_LOCAL"
        case .dpdLocalRef: "DPD_LOCAL_REF"
        case .dpdPoland: "DPD_POLAND"
        case .dpdRo: "DPD_RO"
        case .dpdRu: "DPD_RU"
        case .dpex: "DPEX"
        case .dpeExpress: "DPE_EXPRESS"
        case .dpeSouthAfrc: "DPE_SOUTH_AFRC"
        case .dsv: "DSV"
        case .dtdcAu: "DTDC_AU"
        case .dtdcExpress: "DTDC_EXPRESS"
        case .dtdcIn: "DTDC_IN"
        case .dtdExpr: "DTD_EXPR"
        case .dxSftp: "DX_SFTP"
        case .dylt: "DYLT"
        case .dynalogic: "DYNALOGIC"
        case .easyMail: "EASY_MAIL"
        case .ecexpress: "ECEXPRESS"
        case .echo: "ECHO"
        case .ecms: "ECMS"
        case .ecoscooting: "ECOSCOOTING"
        case .efex: "EFEX"
        case .efs: "EFS"
        case .ekart: "EKART"
        case .elianPost: "ELIAN_POST"
        case .empsCn: "EMPS_CN"
        case .endeavourDelivery: "ENDEAVOUR_DELIVERY"
        case .envialiaReference: "ENVIALIA_REFERENCE"
        case .eparcelKr: "EPARCEL_KR"
        case .epstGlbl: "EPST_GLBL"
        case .epBox: "EP_BOX"
        case .eshipping: "ESHIPPING"
        case .espAsm: "ESP_ASM"
        case .espEnvialia: "ESP_ENVIALIA"
        case .espMrw: "ESP_MRW"
        case .espNacex: "ESP_NACEX"
        case .espPacklink: "ESP_PACKLINK"
        case .espRedur: "ESP_REDUR"
        case .etomars: "ETOMARS"
        case .etotal: "ETOTAL"
        case .etsExpress: "ETS_EXPRESS"
        case .euFleetSolutions: "EU_FLEET_SOLUTIONS"
        case .euImx: "EU_IMX"
        case .expresssale: "EXPRESSSALE"
        case .fargood: "FARGOOD"
        case .farInternational: "FAR_INTERNATIONAL"
        case .fastrack: "FASTRACK"
        case .fastrkServ: "FASTRK_SERV"
        case .fastwayIr: "FASTWAY_IR"
        case .fastwayNz: "FASTWAY_NZ"
        case .fdsexpress: "FDSEXPRESS"
        case .fedex: "FEDEX"
        case .fedexCrossborder: "FEDEX_CROSSBORDER"
        case .fedexFr: "FEDEX_FR"
        case .fedexIntlMlserv: "FEDEX_INTL_MLSERV"
        case .fedexPoland: "FEDEX_POLAND"
        case .fedexUk: "FEDEX_UK"
        case .fetchrWebhook: "FETCHR_WEBHOOK"
        case .fiege: "FIEGE"
        case .fiegeNl: "FIEGE_NL"
        case .firstmile: "FIRSTMILE"
        case .flashexpress: "FLASHEXPRESS"
        case .fmx: "FMX"
        case .fonsen: "FONSEN"
        case .forrun: "FORRUN"
        case .freightquote: "FREIGHTQUOTE"
        case .freterapido: "FRETERAPIDO"
        case .frBert: "FR_BERT"
        case .frColis: "FR_COLIS"
        case .frExapaq: "FR_EXAPAQ"
        case .frGeodis: "FR_GEODIS"
        case .frGls: "FR_GLS"
        case .fulfilla: "FULFILLA"
        case .fulfillme: "FULFILLME"
        case .furdeco: "FURDECO"
        case .gac: "GAC"
        case .gangbao: "GANGBAO"
        case .gba: "GBA"
        case .gbsBroker: "GBS_BROKER"
        case .gbApc: "GB_APC"
        case .gbArrow: "GB_ARROW"
        case .gbNorsk: "GB_NORSK"
        case .gbPanther: "GB_PANTHER"
        case .gbTuffnells: "GB_TUFFNELLS"
        case .geis: "GEIS"
        case .gelExpress: "GEL_EXPRESS"
        case .gemworldwide: "GEMWORLDWIDE"
        case .generalOvernight: "GENERAL_OVERNIGHT"
        case .genikiGr: "GENIKI_GR"
        case .geodisEspace: "GEODIS_ESPACE"
        case .geswl: "GESWL"
        case .giaoHang: "GIAO_HANG"
        case .gioExpress: "GIO_EXPRESS"
        case .globaltranz: "GLOBALTRANZ"
        case .globalAbf: "GLOBAL_ABF"
        case .globalEstes: "GLOBAL_ESTES"
        case .globalExpress: "GLOBAL_EXPRESS"
        case .globalIparcel: "GLOBAL_IPARCEL"
        case .globalTnt: "GLOBAL_TNT"
        case .globavend: "GLOBAVEND"
        case .glsCrotia: "GLS_CROTIA"
        case .glsCz: "GLS_CZ"
        case .glsIt: "GLS_IT"
        case .glsItaly: "GLS_ITALY"
        case .glsSlov: "GLS_SLOV"
        case .glsSloven: "GLS_SLOVEN"
        case .goglobalpost: "GOGLOBALPOST"
        case .gojek: "GOJEK"
        case .grabWebhook: "GRAB_WEBHOOK"
        case .grupo: "GRUPO"
        case .grElta: "GR_ELTA"
        case .gsiExpress: "GSI_EXPRESS"
        case .gso: "GSO"
        case .happy2point: "HAPPY2POINT"
        case .hctLogistics: "HCT_LOGISTICS"
        case .hdb: "HDB"
        case .hdbBox: "HDB_BOX"
        case .hellmann: "HELLMANN"
        case .helthjem: "HELTHJEM"
        case .heppner: "HEPPNER"
        case .heppnerFr: "HEPPNER_FR"
        case .hermes: "HERMES"
        case .hermes2MannHandling: "HERMES_2MANN_HANDLING"
        case .hermesDe: "HERMES_DE"
        case .hhExp: "HH_EXP"
        case .hipshipper: "HIPSHIPPER"
        case .hkd: "HKD"
        case .hkFlytExpress: "HK_FLYT_EXPRESS"
        case .hkFourPxExpress: "HK_FOUR_PX_EXPRESS"
        case .hkPost: "HK_POST"
        case .hkTgx: "HK_TGX"
        case .holisol: "HOLISOL"
        case .homeDeliverySolutions: "HOME_DELIVERY_SOLUTIONS"
        case .houndexpress: "HOUNDEXPRESS"
        case .hrparcel: "HRPARCEL"
        case .hrvHrvatska: "HRV_HRVATSKA"
        case .huahanExpress: "HUAHAN_EXPRESS"
        case .hunterExpress: "HUNTER_EXPRESS"
        case .huodull: "HUODULL"
        case .hxExpress: "HX_EXPRESS"
        case .ibeone: "IBEONE"
        case .icumulus: "ICUMULUS"
        case .idexpress: "IDEXPRESS"
        case .idnJne: "IDN_JNE"
        case .idnLionParcel: "IDN_LION_PARCEL"
        case .idnPandu: "IDN_PANDU"
        case .iml: "IML"
        case .indopaket: "INDOPAKET"
        case .indBluedart: "IND_BLUEDART"
        case .indDelhivery: "IND_DELHIVERY"
        case .indDelivree: "IND_DELIVREE"
        case .indDotzot: "IND_DOTZOT"
        case .indEcom: "IND_ECOM"
        case .indFirstflight: "IND_FIRSTFLIGHT"
        case .indGati: "IND_GATI"
        case .indGojavas: "IND_GOJAVAS"
        case .indProfessionalCouriers: "IND_PROFESSIONAL_COURIERS"
        case .indSafeexpress: "IND_SAFEEXPRESS"
        case .indXpressbees: "IND_XPRESSBEES"
        case .inpostPaczkomaty: "INPOST_PACZKOMATY"
        case .integra2Ftp: "INTEGRA2_FTP"
        case .intelipost: "INTELIPOST"
        case .intelValley: "INTEL_VALLEY"
        case .interparcelAu: "INTERPARCEL_AU"
        case .interparcelNz: "INTERPARCEL_NZ"
        case .interparcelUk: "INTERPARCEL_UK"
        case .intexpress: "INTEXPRESS"
        case .israelPost: "ISRAEL_POST"
        case .isrPostDomestic: "ISR_POST_DOMESTIC"
        case .itDhlEcommerce: "IT_DHL_ECOMMERCE"
        case .itFercam: "IT_FERCAM"
        case .itNexive: "IT_NEXIVE"
        case .itPosteItalia: "IT_POSTE_ITALIA"
        case .itTnt: "IT_TNT"
        case .ivoyWebhook: "IVOY_WEBHOOK"
        case .iDika: "I_DIKA"
        case .janco: "JANCO"
        case .janio: "JANIO"
        case .jerseyPost: "JERSEY_POST"
        case .jetShip: "JET_SHIP"
        case .jindouyun: "JINDOUYUN"
        case .jinsung: "JINSUNG"
        case .jocom: "JOCOM"
        case .joomLogis: "JOOM_LOGIS"
        case .joyingBox: "JOYING_BOX"
        case .jpnJapanPost: "JPN_JAPAN_POST"
        case .jpnSagawa: "JPN_SAGAWA"
        case .jpKuroNekoYamatoUnyuu: "JP_KURO_NEKO_YAMATO_UNYUU"
        case .jsExpress: "JS_EXPRESS"
        case .jtexpress: "JTEXPRESS"
        case .jtexpressVn: "JTEXPRESS_VN"
        case .jx: "JX"
        case .jNet: "J_NET"
        case .k1Express: "K1_EXPRESS"
        case .kangarooMy: "KANGAROO_MY"
        case .kec: "KEC"
        case .kerrytj: "KERRYTJ"
        case .kerryttcVn: "KERRYTTC_VN"
        case .kerryEcommerce: "KERRY_ECOMMERCE"
        case .kgmhub: "KGMHUB"
        case .khmCambodiaPost: "KHM_CAMBODIA_POST"
        case .korEcargo: "KOR_ECARGO"
        case .kpost: "KPOST"
        case .krKoreaPost: "KR_KOREA_POST"
        case .kuehne: "KUEHNE"
        case .kurasi: "KURASI"
        case .kweGlobal: "KWE_GLOBAL"
        case .kwt: "KWT"
        case .kyungdongParcel: "KYUNGDONG_PARCEL"
        case .kyExpress: "KY_EXPRESS"
        case .lalamove: "LALAMOVE"
        case .landmarkGlobal: "LANDMARK_GLOBAL"
        case .landmarkGlobalReference: "LANDMARK_GLOBAL_REFERENCE"
        case .latvijasPasts: "LATVIJAS_PASTS"
        case .laPosteSuivi: "LA_POSTE_SUIVI"
        case .lbcexpressFtp: "LBCEXPRESS_FTP"
        case .leader: "LEADER"
        case .legionExpress: "LEGION_EXPRESS"
        case .lexship: "LEXSHIP"
        case .lhtExpress: "LHT_EXPRESS"
        case .liccardiExpress: "LICCARDI_EXPRESS"
        case .liefery: "LIEFERY"
        case .line: "LINE"
        case .linkbridge: "LINKBRIDGE"
        case .locusWebhook: "LOCUS_WEBHOOK"
        case .logisters: "LOGISTERS"
        case .logisticsworldwideHk: "LOGISTICSWORLDWIDE_HK"
        case .logistika: "LOGISTIKA"
        case .logistyxTransgroup: "LOGISTYX_TRANSGROUP"
        case .lonestar: "LONESTAR"
        case .loomisExpress: "LOOMIS_EXPRESS"
        case .lotte: "LOTTE"
        case .ltianexp: "LTIANEXP"
        case .ltl: "LTL"
        case .ltuLietuvos: "LTU_LIETUVOS"
        case .magyarHu: "MAGYAR_HU"
        case .mailamericas: "MAILAMERICAS"
        case .mailplusJpn: "MAILPLUS_JPN"
        case .mailPlus: "MAIL_PLUS"
        case .mainfreight: "MAINFREIGHT"
        case .mainway: "MAINWAY"
        case .matdespatch: "MATDESPATCH"
        case .matkahuolto: "MATKAHUOLTO"
        case .mbw: "MBW"
        case .mexAeroflash: "MEX_AEROFLASH"
        case .mexEstafeta: "MEX_ESTAFETA"
        case .mexRedpack: "MEX_REDPACK"
        case .mexSenda: "MEX_SENDA"
        case .mglobal: "MGLOBAL"
        case .mikropakket: "MIKROPAKKET"
        case .mikropakketBe: "MIKROPAKKET_BE"
        case .milkman: "MILKMAN"
        case .moreLink: "MORE_LINK"
        case .morningExpress: "MORNING_EXPRESS"
        case .mrwFtp: "MRW_FTP"
        case .mxe: "MXE"
        case .mxCargo: "MX_CARGO"
        case .myhermes: "MYHERMES"
        case .mysAirpak: "MYS_AIRPAK"
        case .mysEms: "MYS_EMS"
        case .mysGdex: "MYS_GDEX"
        case .mysMypostOnline: "MYS_MYPOST_ONLINE"
        case .mysMysPost: "MYS_MYS_POST"
        case .mysSkynet: "MYS_SKYNET"
        case .mXpress: "M_XPRESS"
        case .nacex: "NACEX"
        case .nacexEs: "NACEX_ES"
        case .nanjingwoyuan: "NANJINGWOYUAN"
        case .nationalSameday: "NATIONAL_SAMEDAY"
        case .nationex: "NATIONEX"
        case .nationwideMy: "NATIONWIDE_MY"
        case .neway: "NEWAY"
        case .neweggexpress: "NEWEGGEXPRESS"
        case .newgistics: "NEWGISTICS"
        case .newzealandCouriers: "NEWZEALAND_COURIERS"
        case .ngCourierplus: "NG_COURIERPLUS"
        case .nhansSolutions: "NHANS_SOLUTIONS"
        case .nimExpress: "NIM_EXPRESS"
        case .ninjavanMy: "NINJAVAN_MY"
        case .ninjavanSg: "NINJAVAN_SG"
        case .ninjavanThai: "NINJAVAN_THAI"
        case .ninjavanWb: "NINJAVAN_WB"
        case .nipostNg: "NIPOST_NG"
        case .nldDhl: "NLD_DHL"
        case .nldGls: "NLD_GLS"
        case .nldPostnl: "NLD_POSTNL"
        case .nldTransmission: "NLD_TRANSMISSION"
        case .novaPoshta: "NOVA_POSHTA"
        case .novaPoshtaInt: "NOVA_POSHTA_INT"
        case .noxNachtexpress: "NOX_NACHTEXPRESS"
        case .noxNightTimeExpress: "NOX_NIGHT_TIME_EXPRESS"
        case .ntlogisticsVn: "NTLOGISTICS_VN"
        case .nzCourierPost: "NZ_COURIER_POST"
        case .nzNzPost: "NZ_NZ_POST"
        case .ocs: "OCS"
        case .ocsWorldwide: "OCS_WORLDWIDE"
        case .okayparcel: "OKAYPARCEL"
        case .omniparcel: "OMNIPARCEL"
        case .omniva: "OMNIVA"
        case .oneclick: "ONECLICK"
        case .oneworldexpress: "ONEWORLDEXPRESS"
        case .orangeDs: "ORANGE_DS"
        case .osmWorldwide: "OSM_WORLDWIDE"
        case .overseExp: "OVERSE_EXP"
        case .p2pTrc: "P2P_TRC"
        case .paackWebhook: "PAACK_WEBHOOK"
        case .padtf: "PADTF"
        case .pago: "PAGO"
        case .palexpress: "PALEXPRESS"
        case .palletways: "PALLETWAYS"
        case .palletNetwork: "PALLET_NETWORK"
        case .pantherReference: "PANTHER_REFERENCE"
        case .panAsia: "PAN_ASIA"
        case .paperfly: "PAPERFLY"
        case .paperExpress: "PAPER_EXPRESS"
        case .paquetexpress: "PAQUETEXPRESS"
        case .parcel2go: "PARCEL2GO"
        case .parcelinklogistics: "PARCELINKLOGISTICS"
        case .parcelledIn: "PARCELLED_IN"
        case .parcelone: "PARCELONE"
        case .parcelpalWebhook: "PARCELPAL_WEBHOOK"
        case .parcelpoint: "PARCELPOINT"
        case .parcelpostSg: "PARCELPOST_SG"
        case .parcel2Post: "PARCEL_2_POST"
        case .parknparcel: "PARKNPARCEL"
        case .pcfcorp: "PCFCORP"
        case .pfcexpress: "PFCEXPRESS"
        case .pflogistics: "PFLOGISTICS"
        case .phlAir21: "PHL_AIR21"
        case .phlAirspeed: "PHL_AIRSPEED"
        case .phlJamexpress: "PHL_JAMEXPRESS"
        case .pickrr: "PICKRR"
        case .pickup: "PICKUP"
        case .pickuppMys: "PICKUPP_MYS"
        case .pickuppSgp: "PICKUPP_SGP"
        case .pilotFreight: "PILOT_FREIGHT"
        case .pilLogistics: "PIL_LOGISTICS"
        case .pitneyBowes: "PITNEY_BOWES"
        case .pittohio: "PITTOHIO"
        case .pixsell: "PIXSELL"
        case .planzer: "PLANZER"
        case .plusLogUk: "PLUS_LOG_UK"
        case .plPocztaPolska: "PL_POCZTA_POLSKA"
        case .polSiodemka: "POL_SIODEMKA"
        case .ponyExpress: "PONY_EXPRESS"
        case .postaPlus: "POSTA_PLUS"
        case .postaRo: "POSTA_RO"
        case .postaUkr: "POSTA_UKR"
        case .postenNorge: "POSTEN_NORGE"
        case .posti: "POSTI"
        case .postnlIntl3S: "POSTNL_INTL_3S"
        case .postnlInt3S: "POSTNL_INT_3_S"
        case .postnordLogistics: "POSTNORD_LOGISTICS"
        case .postnordLogisticsDk: "POSTNORD_LOGISTICS_DK"
        case .posturIs: "POSTUR_IS"
        case .postSerbia: "POST_SERBIA"
        case .postSlovenia: "POST_SLOVENIA"
        case .presidentTrans: "PRESIDENT_TRANS"
        case .pressiode: "PRESSIODE"
        case .primamulticipta: "PRIMAMULTICIPTA"
        case .promeddelivery: "PROMEDDELIVERY"
        case .prtChronopost: "PRT_CHRONOPOST"
        case .prtCtt: "PRT_CTT"
        case .prtIntSeur: "PRT_INT_SEUR"
        case .prtSeur: "PRT_SEUR"
        case .pts: "PTS"
        case .pttPost: "PTT_POST"
        case .quantium: "QUANTIUM"
        case .qwintry: "QWINTRY"
        case .rabenGroup: "RABEN_GROUP"
        case .rafPh: "RAF_PH"
        case .raiderex: "RAIDEREX"
        case .ram: "RAM"
        case .rcl: "RCL"
        case .rincos: "RINCOS"
        case .rlUs: "RL_US"
        case .roadbull: "ROADBULL"
        case .roadrunnerFreight: "ROADRUNNER_FREIGHT"
        case .rocketParcel: "ROCKET_PARCEL"
        case .routificWebhook: "ROUTIFIC_WEBHOOK"
        case .royalMail: "ROYAL_MAIL"
        case .rpd2man: "RPD2MAN"
        case .rpx: "RPX"
        case .rpxlogistics: "RPXLOGISTICS"
        case .rpxId: "RPX_ID"
        case .russianPost: "RUSSIAN_POST"
        case .ruston: "RUSTON"
        case .rzyexpress: "RZYEXPRESS"
        case .saiaFreight: "SAIA_FREIGHT"
        case .sailpost: "SAILPOST"
        case .sapExpress: "SAP_EXPRESS"
        case .sauSaudiPost: "SAU_SAUDI_POST"
        case .scudexExpress: "SCUDEX_EXPRESS"
        case .sdaIt: "SDA_IT"
        case .sdhScm: "SDH_SCM"
        case .sefl: "SEFL"
        case .seino: "SEINO"
        case .sekologistics: "SEKOLOGISTICS"
        case .sekoSftp: "SEKO_SFTP"
        case .sending: "SENDING"
        case .sendit: "SENDIT"
        case .sendle: "SENDLE"
        case .seurEs: "SEUR_ES"
        case .seurSpApi: "SEUR_SP_API"
        case .sfb2c: "SFB2C"
        case .sfcservice: "SFCSERVICE"
        case .sfcLogistics: "SFC_LOGISTICS"
        case .sfplusWebhook: "SFPLUS_WEBHOOK"
        case .sfEx: "SF_EX"
        case .sgDetrack: "SG_DETRACK"
        case .sgQxpress: "SG_QXPRESS"
        case .sgSgPost: "SG_SG_POST"
        case .sgSpeedpost: "SG_SPEEDPOST"
        case .sgTaqbin: "SG_TAQBIN"
        case .shenzhen: "SHENZHEN"
        case .shipentegra: "SHIPENTEGRA"
        case .shippit: "SHIPPIT"
        case .shipter: "SHIPTER"
        case .shiptor: "SHIPTOR"
        case .shipGate: "SHIP_GATE"
        case .shipItAsia: "SHIP_IT_ASIA"
        case .shopfans: "SHOPFANS"
        case .shreenandancourier: "SHREENANDANCOURIER"
        case .shreetirupati: "SHREETIRUPATI"
        case .shreeAnjaniCourier: "SHREE_ANJANI_COURIER"
        case .shreeMaruti: "SHREE_MARUTI"
        case .simplypost: "SIMPLYPOST"
        case .sinotrans: "SINOTRANS"
        case .sinGlbl: "SIN_GLBL"
        case .skybox: "SKYBOX"
        case .skynetUae: "SKYNET_UAE"
        case .skynetUk: "SKYNET_UK"
        case .skynetWorldwide: "SKYNET_WORLDWIDE"
        case .skynetZa: "SKYNET_ZA"
        case .skyPostal: "SKY_POSTAL"
        case .skPosta: "SK_POSTA"
        case .smgExpress: "SMG_EXPRESS"
        case .smooth: "SMOOTH"
        case .smsaExpress: "SMSA_EXPRESS"
        case .sonictl: "SONICTL"
        case .southAfricanPostOffice: "SOUTH_AFRICAN_POST_OFFICE"
        case .speedcouriersGr: "SPEEDCOURIERS_GR"
        case .speedee: "SPEEDEE"
        case .speedexcourier: "SPEEDEXCOURIER"
        case .spoton: "SPOTON"
        case .springGds: "SPRING_GDS"
        case .sreKorea: "SRE_KOREA"
        case .stallionexpress: "STALLIONEXPRESS"
        case .starken: "STARKEN"
        case .starTrackExpress: "STAR_TRACK_EXPRESS"
        case .starTrackNextFlight: "STAR_TRACK_NEXT_FLIGHT"
        case .stepforwardfs: "STEPFORWARDFS"
        case .stone3pl: "STONE3PL"
        case .streckTransport: "STRECK_TRANSPORT"
        case .sutton: "SUTTON"
        case .swePostnord: "SWE_POSTNORD"
        case .swishipDe: "SWISHIP_DE"
        case .swissPostFtp: "SWISS_POST_FTP"
        case .sypost: "SYPOST"
        case .szendex: "SZENDEX"
        case .taqbinHk: "TAQBIN_HK"
        case .taqbinMy: "TAQBIN_MY"
        case .tarrive: "TARRIVE"
        case .tazmanianFreight: "TAZMANIAN_FREIGHT"
        case .tckExpress: "TCK_EXPRESS"
        case .tcs: "TCS"
        case .tfm: "TFM"
        case .tforceFinalmile: "TFORCE_FINALMILE"
        case .thabitLogistics: "THABIT_LOGISTICS"
        case .thaDynamicLogistics: "THA_DYNAMIC_LOGISTICS"
        case .thaKerry: "THA_KERRY"
        case .thaThailandPost: "THA_THAILAND_POST"
        case .thecourierguy: "THECOURIERGUY"
        case .thedeliverygroup: "THEDELIVERYGROUP"
        case .thenileWebhook: "THENILE_WEBHOOK"
        case .tigfreight: "TIGFREIGHT"
        case .tikiId: "TIKI_ID"
        case .tipsa: "TIPSA"
        case .tnt: "TNT"
        case .tntClickIt: "TNT_CLICK_IT"
        case .tntFr: "TNT_FR"
        case .tntNl: "TNT_NL"
        case .tntRefr: "TNT_REFR"
        case .tntUk: "TNT_UK"
        case .tntUkRefr: "TNT_UK_REFR"
        case .toll: "TOLL"
        case .tollNz: "TOLL_NZ"
        case .tolos: "TOLOS"
        case .tophatterexpress: "TOPHATTEREXPRESS"
        case .topyou: "TOPYOU"
        case .totalExpress: "TOTAL_EXPRESS"
        case .tourline: "TOURLINE"
        case .trackon: "TRACKON"
        case .transKargo: "TRANS_KARGO"
        case .trumpcard: "TRUMPCARD"
        case .trunkrsWebhook: "TRUNKRS_WEBHOOK"
        case .tuffnellsReference: "TUFFNELLS_REFERENCE"
        case .twoGo: "TWO_GO"
        case .twTaiwanPost: "TW_TAIWAN_POST"
        case .ubiLogistics: "UBI_LOGISTICS"
        case .ucExpre: "UC_EXPRE"
        case .uds: "UDS"
        case .ukCollectplus: "UK_COLLECTPLUS"
        case .ukDpd: "UK_DPD"
        case .ukNightline: "UK_NIGHTLINE"
        case .ukParcelforce: "UK_PARCELFORCE"
        case .ukUkMail: "UK_UK_MAIL"
        case .ukXdp: "UK_XDP"
        case .ukYodel: "UK_YODEL"
        case .ups: "UPS"
        case .upsFreight: "UPS_FREIGHT"
        case .upsMailInnovations: "UPS_MAIL_INNOVATIONS"
        case .upsReference: "UPS_REFERENCE"
        case .usfReddaway: "USF_REDDAWAY"
        case .uship: "USHIP"
        case .usps: "USPS"
        case .usGlobegistics: "US_GLOBEGISTICS"
        case .usLasership: "US_LASERSHIP"
        case .usOldDominion: "US_OLD_DOMINION"
        case .usOntrac: "US_ONTRAC"
        case .usYrc: "US_YRC"
        case .vamox: "VAMOX"
        case .venipak: "VENIPAK"
        case .viaeurope: "VIAEUROPE"
        case .viaExpress: "VIA_EXPRESS"
        case .virtransport: "VIRTRANSPORT"
        case .viwo: "VIWO"
        case .vnmVietnamPost: "VNM_VIETNAM_POST"
        case .vnmViettelpost: "VNM_VIETTELPOST"
        case .wahanaId: "WAHANA_ID"
        case .wanbexpress: "WANBEXPRESS"
        case .weaship: "WEASHIP"
        case .wepost: "WEPOST"
        case .westbankCourier: "WESTBANK_COURIER"
        case .westgateGl: "WESTGATE_GL"
        case .whistl: "WHISTL"
        case .winit: "WINIT"
        case .wiseloads: "WISELOADS"
        case .wiseExpress: "WISE_EXPRESS"
        case .wizmo: "WIZMO"
        case .wmg: "WMG"
        case .wndirect: "WNDIRECT"
        case .wyngs: "WYNGS"
        case .xdeWebhook: "XDE_WEBHOOK"
        case .xdpUkReference: "XDP_UK_REFERENCE"
        case .xlExpress: "XL_EXPRESS"
        case .xpertDelivery: "XPERT_DELIVERY"
        case .xpost: "XPOST"
        case .xpoLogistics: "XPO_LOGISTICS"
        case .xpressenDk: "XPRESSEN_DK"
        case .xqExpress: "XQ_EXPRESS"
        case .yakit: "YAKIT"
        case .yanwen: "YANWEN"
        case .ydhExpress: "YDH_EXPRESS"
        case .yingnuoLogistics: "YINGNUO_LOGISTICS"
        case .yodelDir: "YODEL_DIR"
        case .yodelIntnl: "YODEL_INTNL"
        case .yto: "YTO"
        case .yunexpress: "YUNEXPRESS"
        case .yurticiKargo: "YURTICI_KARGO"
        case .yusen: "YUSEN"
        case .zajilExpress: "ZAJIL_EXPRESS"
        case .zaCourierit: "ZA_COURIERIT"
        case .zaFastway: "ZA_FASTWAY"
        case .zaSpecialisedFreight: "ZA_SPECIALISED_FREIGHT"
        case .zeek2Door: "ZEEK_2_DOOR"
        case .zeleris: "ZELERIS"
        case .zeptoExpress: "ZEPTO_EXPRESS"
        case .zesExpress: "ZES_EXPRESS"
        case .ziingfinalmile: "ZIINGFINALMILE"
        case .zinc: "ZINC"
        case .zjsExpress: "ZJS_EXPRESS"
        case .ztoExpress: "ZTO_EXPRESS"
        case .zyllem: "ZYLLEM"
        case .other(let value): value
        }
    }
}

extension PayPalContracts.API.V1.Shipping.Trackers.Request.Replace.ShipmentDirection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FORWARD": .forward
            case "RETURN": .`return`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .forward: "FORWARD"
        case .`return`: "RETURN"
        case .other(let value): value
        }
    }
}

extension PayPalContracts.API.V1.Shipping.Trackers.Request.Replace.ShipmentUploader {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MERCHANT": .merchant
            case "CONSUMER": .consumer
            case "PARTNER": .partner
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .merchant: "MERCHANT"
        case .consumer: "CONSUMER"
        case .partner: "PARTNER"
        case .other(let value): value
        }
    }
}

extension PayPalContracts.API.V1.Shipping.Trackers.Request.Replace {
    public enum TrackingNumberType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case carrierProvided
        case e2ePartnerProvided
        case other(String)
    }
}

extension PayPalContracts.API.V1.Shipping.Trackers.Request.Replace {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cancelled
        case delivered
        case localPickup
        case onHold
        case shipped
        case shipmentCreated
        case droppedOff
        case inTransit
        case returned
        case labelPrinted
        case error
        case unconfirmed
        case pickupFailed
        case deliveryDelayed
        case deliveryScheduled
        case deliveryFailed
        case inreturn
        case inProcess
        case new
        case void
        case processed
        case notShipped
        case completed
        case other(String)
    }
}

extension PayPalContracts.API.V1.Shipping.Trackers.Request.Replace {
    public enum Carrier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _2Ebox
        case _360Lion
        case _3Jmslogistics
        case _472
        case _6Ls
        case a1post
        case aaaCooper
        case abcustom
        case abxexpressMy
        case acommmerce
        case acsworldwide
        case acsGr
        case aderonline
        case adicional
        case adsone
        case aduiepyle
        case aeronet
        case aex
        case afllogFtp
        case agility
        case airmeeWebhook
        case airCanadaGlobal
        case alfatrex
        case alliedexpress
        case alljoy
        case alphafast
        case alwaysExpress
        case amazon
        case amazonFbaSwiship
        case amazonShipMcf
        case amstan
        case amsGrp
        case andreani
        case anicamBox
        case anjun
        case anserx
        case anPost
        case aoCourier
        case aoDeutschland
        case apcOvernight
        case apcOvernightConnum
        case apg
        case aprisaexpress
        case aquiline
        case aramex
        case aramexAu
        case arcoSpedizioni
        case areEmiratesPost
        case argOca
        case arkLogistics
        case ase
        case asendiaHk
        case asendiaUk
        case asendiaUsa
        case asigna
        case aupostCn
        case austrianPostExpress
        case ausStartrack
        case ausToll
        case auAustrianPost
        case auAuPost
        case auTnt
        case averitt
        case belDhl
        case belRs
        case bestwayparcel
        case beBpost
        case beKiala
        case bgBulgarianPost
        case bhPosta
        case bhWorldwide
        case birdsystem
        case bjshomedelivery
        case blinklastmile
        case blrBelpost
        case bluecare
        case bluestar
        case bluex
        case bneed
        case bombinoexp
        case bond
        case bondscouriers
        case borderexpress
        case boxBerry
        case bpostInt
        case braCorreios
        case bring
        case brouwerTransport
        case brtIt
        case brtItParcelid
        case brtItSenderRef
        case budbeeWebhook
        case buylogic
        case bTwoCEurope
        case caeDelivers
        case cainiao
        case caribou
        case carriers
        case carryFlap
        case caCanadaPost
        case caCanpar
        case caGreyhound
        case caPurolator
        case cblLogistica
        case cdek
        case cdekTr
        case celeritas
        case celloSquare
        case ceskaCz
        case ceva
        case cflLogistics
        case cgsExpress
        case championLogistics
        case chitchats
        case choirExp
        case chrobinson
        case chronopostFr
        case chukou1
        case chSwissPostPriority
        case citylinkMy
        case cjpacket
        case cjCentury
        case cjGls
        case cjHkInternational
        case cjIntMy
        case cjKr
        case cjLogistics
        case cjTh
        case clevyLinks
        case cleLogistics
        case cloudwishAsia
        case cndexpress
        case cnexps
        case cnwangtong
        case cn17Post
        case cnBestexpress
        case cnBoxc
        case cnChinaPostEms
        case cnDpex
        case cnEms
        case cnEquick
        case cnJcex
        case cnPaypalPackage
        case cnPost56
        case cnSfExpress
        case cnSto
        case cnWedo
        case cnWishpost
        case cnYunda
        case colisPrive
        case collectco
        case collivery
        case cometTech
        case continental
        case conWay
        case coordinadora
        case copaCourier
        case cope
        case corporatecouriersWebhook
        case correosDeMexico
        case correosEs
        case correosExpress
        case correoUy
        case costmeticsnow
        case courantPlus
        case courex
        case couriersPlease
        case cpacket
        case cpex
        case croshot
        case cse
        case ctcExpress
        case cubyn
        case cuckooexpress
        case cyprusPostCyp
        case daiglobaltrack
        case dajin
        case danskeFragt
        case dawnWing
        case daytonFreight
        case dbschenkerB2b
        case dbschenkerSe
        case dbschenkerSv
        case ddexpress
        case dealersend
        case deliveryontime
        case delnext
        case deltecUk
        case demandship
        case descartes
        case designertransportWebhook
        case destiny
        case dexI
        case deAsendia
        case deDeutsche
        case deDeutschePostDhlWithinEuropeTracknet
        case deDhlExpress
        case deDpdDelistrack
        case deGls
        case dhl
        case dhlActiveTracing
        case dhlAu
        case dhlBenelux
        case dhlEcomerceAsa
        case dhlEs
        case dhlFr
        case dhlFreight
        case dhlGlobalMailAsia
        case dhlHk
        case dhlJp
        case dhlParcelEs
        case dhlParcelNl
        case dhlParcelRu
        case dhlPl
        case dhlRefr
        case dhlSg
        case dhlSupplyChain
        case dhlUk
        case diamondEurogistics
        case dicom
        case didadi
        case dimerco
        case directcouriers
        case directlog
        case directparcels
        case dmmNetwork
        case dmsMatrix
        case dobropost
        case doora
        case doordashWebhook
        case dpd
        case dpdDelistrack
        case dpdFr
        case dpdHgry
        case dpdHk
        case dpdIr
        case dpdLocal
        case dpdLocalRef
        case dpdPoland
        case dpdRo
        case dpdRu
        case dpex
        case dpeExpress
        case dpeSouthAfrc
        case dsv
        case dtdcAu
        case dtdcExpress
        case dtdcIn
        case dtdExpr
        case dxSftp
        case dylt
        case dynalogic
        case easyMail
        case ecexpress
        case echo
        case ecms
        case ecoscooting
        case efex
        case efs
        case ekart
        case elianPost
        case empsCn
        case endeavourDelivery
        case envialiaReference
        case eparcelKr
        case epstGlbl
        case epBox
        case eshipping
        case espAsm
        case espEnvialia
        case espMrw
        case espNacex
        case espPacklink
        case espRedur
        case etomars
        case etotal
        case etsExpress
        case euFleetSolutions
        case euImx
        case expresssale
        case fargood
        case farInternational
        case fastrack
        case fastrkServ
        case fastwayIr
        case fastwayNz
        case fdsexpress
        case fedex
        case fedexCrossborder
        case fedexFr
        case fedexIntlMlserv
        case fedexPoland
        case fedexUk
        case fetchrWebhook
        case fiege
        case fiegeNl
        case firstmile
        case flashexpress
        case fmx
        case fonsen
        case forrun
        case freightquote
        case freterapido
        case frBert
        case frColis
        case frExapaq
        case frGeodis
        case frGls
        case fulfilla
        case fulfillme
        case furdeco
        case gac
        case gangbao
        case gba
        case gbsBroker
        case gbApc
        case gbArrow
        case gbNorsk
        case gbPanther
        case gbTuffnells
        case geis
        case gelExpress
        case gemworldwide
        case generalOvernight
        case genikiGr
        case geodisEspace
        case geswl
        case giaoHang
        case gioExpress
        case globaltranz
        case globalAbf
        case globalEstes
        case globalExpress
        case globalIparcel
        case globalTnt
        case globavend
        case glsCrotia
        case glsCz
        case glsIt
        case glsItaly
        case glsSlov
        case glsSloven
        case goglobalpost
        case gojek
        case grabWebhook
        case grupo
        case grElta
        case gsiExpress
        case gso
        case happy2point
        case hctLogistics
        case hdb
        case hdbBox
        case hellmann
        case helthjem
        case heppner
        case heppnerFr
        case hermes
        case hermes2MannHandling
        case hermesDe
        case hhExp
        case hipshipper
        case hkd
        case hkFlytExpress
        case hkFourPxExpress
        case hkPost
        case hkTgx
        case holisol
        case homeDeliverySolutions
        case houndexpress
        case hrparcel
        case hrvHrvatska
        case huahanExpress
        case hunterExpress
        case huodull
        case hxExpress
        case ibeone
        case icumulus
        case idexpress
        case idnJne
        case idnLionParcel
        case idnPandu
        case iml
        case indopaket
        case indBluedart
        case indDelhivery
        case indDelivree
        case indDotzot
        case indEcom
        case indFirstflight
        case indGati
        case indGojavas
        case indProfessionalCouriers
        case indSafeexpress
        case indXpressbees
        case inpostPaczkomaty
        case integra2Ftp
        case intelipost
        case intelValley
        case interparcelAu
        case interparcelNz
        case interparcelUk
        case intexpress
        case israelPost
        case isrPostDomestic
        case itDhlEcommerce
        case itFercam
        case itNexive
        case itPosteItalia
        case itTnt
        case ivoyWebhook
        case iDika
        case janco
        case janio
        case jerseyPost
        case jetShip
        case jindouyun
        case jinsung
        case jocom
        case joomLogis
        case joyingBox
        case jpnJapanPost
        case jpnSagawa
        case jpKuroNekoYamatoUnyuu
        case jsExpress
        case jtexpress
        case jtexpressVn
        case jx
        case jNet
        case k1Express
        case kangarooMy
        case kec
        case kerrytj
        case kerryttcVn
        case kerryEcommerce
        case kgmhub
        case khmCambodiaPost
        case korEcargo
        case kpost
        case krKoreaPost
        case kuehne
        case kurasi
        case kweGlobal
        case kwt
        case kyungdongParcel
        case kyExpress
        case lalamove
        case landmarkGlobal
        case landmarkGlobalReference
        case latvijasPasts
        case laPosteSuivi
        case lbcexpressFtp
        case leader
        case legionExpress
        case lexship
        case lhtExpress
        case liccardiExpress
        case liefery
        case line
        case linkbridge
        case locusWebhook
        case logisters
        case logisticsworldwideHk
        case logistika
        case logistyxTransgroup
        case lonestar
        case loomisExpress
        case lotte
        case ltianexp
        case ltl
        case ltuLietuvos
        case magyarHu
        case mailamericas
        case mailplusJpn
        case mailPlus
        case mainfreight
        case mainway
        case matdespatch
        case matkahuolto
        case mbw
        case mexAeroflash
        case mexEstafeta
        case mexRedpack
        case mexSenda
        case mglobal
        case mikropakket
        case mikropakketBe
        case milkman
        case moreLink
        case morningExpress
        case mrwFtp
        case mxe
        case mxCargo
        case myhermes
        case mysAirpak
        case mysEms
        case mysGdex
        case mysMypostOnline
        case mysMysPost
        case mysSkynet
        case mXpress
        case nacex
        case nacexEs
        case nanjingwoyuan
        case nationalSameday
        case nationex
        case nationwideMy
        case neway
        case neweggexpress
        case newgistics
        case newzealandCouriers
        case ngCourierplus
        case nhansSolutions
        case nimExpress
        case ninjavanMy
        case ninjavanSg
        case ninjavanThai
        case ninjavanWb
        case nipostNg
        case nldDhl
        case nldGls
        case nldPostnl
        case nldTransmission
        case novaPoshta
        case novaPoshtaInt
        case noxNachtexpress
        case noxNightTimeExpress
        case ntlogisticsVn
        case nzCourierPost
        case nzNzPost
        case ocs
        case ocsWorldwide
        case okayparcel
        case omniparcel
        case omniva
        case oneclick
        case oneworldexpress
        case orangeDs
        case osmWorldwide
        case overseExp
        case p2pTrc
        case paackWebhook
        case padtf
        case pago
        case palexpress
        case palletways
        case palletNetwork
        case pantherReference
        case panAsia
        case paperfly
        case paperExpress
        case paquetexpress
        case parcel2go
        case parcelinklogistics
        case parcelledIn
        case parcelone
        case parcelpalWebhook
        case parcelpoint
        case parcelpostSg
        case parcel2Post
        case parknparcel
        case pcfcorp
        case pfcexpress
        case pflogistics
        case phlAir21
        case phlAirspeed
        case phlJamexpress
        case pickrr
        case pickup
        case pickuppMys
        case pickuppSgp
        case pilotFreight
        case pilLogistics
        case pitneyBowes
        case pittohio
        case pixsell
        case planzer
        case plusLogUk
        case plPocztaPolska
        case polSiodemka
        case ponyExpress
        case postaPlus
        case postaRo
        case postaUkr
        case postenNorge
        case posti
        case postnlIntl3S
        case postnlInt3S
        case postnordLogistics
        case postnordLogisticsDk
        case posturIs
        case postSerbia
        case postSlovenia
        case presidentTrans
        case pressiode
        case primamulticipta
        case promeddelivery
        case prtChronopost
        case prtCtt
        case prtIntSeur
        case prtSeur
        case pts
        case pttPost
        case quantium
        case qwintry
        case rabenGroup
        case rafPh
        case raiderex
        case ram
        case rcl
        case rincos
        case rlUs
        case roadbull
        case roadrunnerFreight
        case rocketParcel
        case routificWebhook
        case royalMail
        case rpd2man
        case rpx
        case rpxlogistics
        case rpxId
        case russianPost
        case ruston
        case rzyexpress
        case saiaFreight
        case sailpost
        case sapExpress
        case sauSaudiPost
        case scudexExpress
        case sdaIt
        case sdhScm
        case sefl
        case seino
        case sekologistics
        case sekoSftp
        case sending
        case sendit
        case sendle
        case seurEs
        case seurSpApi
        case sfb2c
        case sfcservice
        case sfcLogistics
        case sfplusWebhook
        case sfEx
        case sgDetrack
        case sgQxpress
        case sgSgPost
        case sgSpeedpost
        case sgTaqbin
        case shenzhen
        case shipentegra
        case shippit
        case shipter
        case shiptor
        case shipGate
        case shipItAsia
        case shopfans
        case shreenandancourier
        case shreetirupati
        case shreeAnjaniCourier
        case shreeMaruti
        case simplypost
        case sinotrans
        case sinGlbl
        case skybox
        case skynetUae
        case skynetUk
        case skynetWorldwide
        case skynetZa
        case skyPostal
        case skPosta
        case smgExpress
        case smooth
        case smsaExpress
        case sonictl
        case southAfricanPostOffice
        case speedcouriersGr
        case speedee
        case speedexcourier
        case spoton
        case springGds
        case sreKorea
        case stallionexpress
        case starken
        case starTrackExpress
        case starTrackNextFlight
        case stepforwardfs
        case stone3pl
        case streckTransport
        case sutton
        case swePostnord
        case swishipDe
        case swissPostFtp
        case sypost
        case szendex
        case taqbinHk
        case taqbinMy
        case tarrive
        case tazmanianFreight
        case tckExpress
        case tcs
        case tfm
        case tforceFinalmile
        case thabitLogistics
        case thaDynamicLogistics
        case thaKerry
        case thaThailandPost
        case thecourierguy
        case thedeliverygroup
        case thenileWebhook
        case tigfreight
        case tikiId
        case tipsa
        case tnt
        case tntClickIt
        case tntFr
        case tntNl
        case tntRefr
        case tntUk
        case tntUkRefr
        case toll
        case tollNz
        case tolos
        case tophatterexpress
        case topyou
        case totalExpress
        case tourline
        case trackon
        case transKargo
        case trumpcard
        case trunkrsWebhook
        case tuffnellsReference
        case twoGo
        case twTaiwanPost
        case ubiLogistics
        case ucExpre
        case uds
        case ukCollectplus
        case ukDpd
        case ukNightline
        case ukParcelforce
        case ukUkMail
        case ukXdp
        case ukYodel
        case ups
        case upsFreight
        case upsMailInnovations
        case upsReference
        case usfReddaway
        case uship
        case usps
        case usGlobegistics
        case usLasership
        case usOldDominion
        case usOntrac
        case usYrc
        case vamox
        case venipak
        case viaeurope
        case viaExpress
        case virtransport
        case viwo
        case vnmVietnamPost
        case vnmViettelpost
        case wahanaId
        case wanbexpress
        case weaship
        case wepost
        case westbankCourier
        case westgateGl
        case whistl
        case winit
        case wiseloads
        case wiseExpress
        case wizmo
        case wmg
        case wndirect
        case wyngs
        case xdeWebhook
        case xdpUkReference
        case xlExpress
        case xpertDelivery
        case xpost
        case xpoLogistics
        case xpressenDk
        case xqExpress
        case yakit
        case yanwen
        case ydhExpress
        case yingnuoLogistics
        case yodelDir
        case yodelIntnl
        case yto
        case yunexpress
        case yurticiKargo
        case yusen
        case zajilExpress
        case zaCourierit
        case zaFastway
        case zaSpecialisedFreight
        case zeek2Door
        case zeleris
        case zeptoExpress
        case zesExpress
        case ziingfinalmile
        case zinc
        case zjsExpress
        case ztoExpress
        case zyllem
        case other(String)
    }
}

extension PayPalContracts.API.V1.Shipping.Trackers.Request.Replace {
    public enum ShipmentDirection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case forward
        case `return`
        case other(String)
    }
}

extension PayPalContracts.API.V1.Shipping.Trackers.Request.Replace {
    public enum ShipmentUploader: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case merchant
        case consumer
        case partner
        case other(String)
    }
}
