public import JSON
public import JSON_Macros

extension PayPal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProcessorResponse: Hashable, Sendable, JSON.Coded {
        public var avsCode: PayPal.ProcessorResponse.AvsCode?
        public var cvvCode: PayPal.ProcessorResponse.CvvCode?
        public var responseCode: PayPal.ProcessorResponse.ResponseCode?
        public var paymentAdviceCode: PayPal.ProcessorResponse.PaymentAdviceCode?

        public init(
            avsCode: PayPal.ProcessorResponse.AvsCode? = nil,
            cvvCode: PayPal.ProcessorResponse.CvvCode? = nil,
            responseCode: PayPal.ProcessorResponse.ResponseCode? = nil,
            paymentAdviceCode: PayPal.ProcessorResponse.PaymentAdviceCode? = nil
        ) {
            self.avsCode = avsCode
            self.cvvCode = cvvCode
            self.responseCode = responseCode
            self.paymentAdviceCode = paymentAdviceCode
        }
    }
}

extension PayPal.ProcessorResponse.AvsCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "A": .a
            case "B": .b
            case "C": .c
            case "D": .d
            case "E": .e
            case "F": .f
            case "G": .g
            case "I": .i
            case "M": .m
            case "N": .n
            case "P": .p
            case "R": .r
            case "S": .s
            case "U": .u
            case "W": .w
            case "X": .x
            case "Y": .y
            case "Z": .z
            case "Null": .null
            case "0": ._0
            case "1": ._1
            case "2": ._2
            case "3": ._3
            case "4": ._4
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .a: "A"
        case .b: "B"
        case .c: "C"
        case .d: "D"
        case .e: "E"
        case .f: "F"
        case .g: "G"
        case .i: "I"
        case .m: "M"
        case .n: "N"
        case .p: "P"
        case .r: "R"
        case .s: "S"
        case .u: "U"
        case .w: "W"
        case .x: "X"
        case .y: "Y"
        case .z: "Z"
        case .null: "Null"
        case ._0: "0"
        case ._1: "1"
        case ._2: "2"
        case ._3: "3"
        case ._4: "4"
        case .other(let value): value
        }
    }
}

extension PayPal.ProcessorResponse.CvvCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "E": .e
            case "I": .i
            case "M": .m
            case "N": .n
            case "P": .p
            case "S": .s
            case "U": .u
            case "X": .x
            case "All others": .allOthers
            case "0": ._0
            case "1": ._1
            case "2": ._2
            case "3": ._3
            case "4": ._4
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .e: "E"
        case .i: "I"
        case .m: "M"
        case .n: "N"
        case .p: "P"
        case .s: "S"
        case .u: "U"
        case .x: "X"
        case .allOthers: "All others"
        case ._0: "0"
        case ._1: "1"
        case ._2: "2"
        case ._3: "3"
        case ._4: "4"
        case .other(let value): value
        }
    }
}

extension PayPal.ProcessorResponse.ResponseCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "0000": ._0000
            case "00N7": ._00N7
            case "0100": ._0100
            case "0390": ._0390
            case "0500": ._0500
            case "0580": ._0580
            case "0800": ._0800
            case "0880": ._0880
            case "0890": ._0890
            case "0960": ._0960
            case "0R00": ._0R00
            case "1000": ._1000
            case "10BR": ._10Br
            case "1300": ._1300
            case "1310": ._1310
            case "1312": ._1312
            case "1317": ._1317
            case "1320": ._1320
            case "1330": ._1330
            case "1335": ._1335
            case "1340": ._1340
            case "1350": ._1350
            case "1352": ._1352
            case "1360": ._1360
            case "1370": ._1370
            case "1380": ._1380
            case "1382": ._1382
            case "1384": ._1384
            case "1390": ._1390
            case "1393": ._1393
            case "5100": ._5100
            case "5110": ._5110
            case "5120": ._5120
            case "5130": ._5130
            case "5135": ._5135
            case "5140": ._5140
            case "5150": ._5150
            case "5160": ._5160
            case "5170": ._5170
            case "5180": ._5180
            case "5190": ._5190
            case "5200": ._5200
            case "5210": ._5210
            case "5400": ._5400
            case "5500": ._5500
            case "5650": ._5650
            case "5700": ._5700
            case "5710": ._5710
            case "5800": ._5800
            case "5900": ._5900
            case "5910": ._5910
            case "5920": ._5920
            case "5930": ._5930
            case "5950": ._5950
            case "6300": ._6300
            case "7600": ._7600
            case "7700": ._7700
            case "7710": ._7710
            case "7800": ._7800
            case "7900": ._7900
            case "8000": ._8000
            case "8010": ._8010
            case "8020": ._8020
            case "8030": ._8030
            case "8100": ._8100
            case "8110": ._8110
            case "8220": ._8220
            case "9100": ._9100
            case "9500": ._9500
            case "9510": ._9510
            case "9520": ._9520
            case "9530": ._9530
            case "9540": ._9540
            case "9600": ._9600
            case "PCNR": .pcnr
            case "PCVV": .pcvv
            case "PP06": .pp06
            case "PPRN": .pprn
            case "PPAD": .ppad
            case "PPAB": .ppab
            case "PPAE": .ppae
            case "PPAG": .ppag
            case "PPAI": .ppai
            case "PPAR": .ppar
            case "PPAU": .ppau
            case "PPAV": .ppav
            case "PPAX": .ppax
            case "PPBG": .ppbg
            case "PPC2": .ppc2
            case "PPCE": .ppce
            case "PPCO": .ppco
            case "PPCR": .ppcr
            case "PPCT": .ppct
            case "PPCU": .ppcu
            case "PPD3": .ppd3
            case "PPDC": .ppdc
            case "PPDI": .ppdi
            case "PPDV": .ppdv
            case "PPDT": .ppdt
            case "PPEF": .ppef
            case "PPEL": .ppel
            case "PPER": .pper
            case "PPEX": .ppex
            case "PPFE": .ppfe
            case "PPFI": .ppfi
            case "PPFR": .ppfr
            case "PPFV": .ppfv
            case "PPGR": .ppgr
            case "PPH1": .pph1
            case "PPIF": .ppif
            case "PPII": .ppii
            case "PPIM": .ppim
            case "PPIT": .ppit
            case "PPLR": .pplr
            case "PPLS": .ppls
            case "PPMB": .ppmb
            case "PPMC": .ppmc
            case "PPMD": .ppmd
            case "PPNC": .ppnc
            case "PPNL": .ppnl
            case "PPNM": .ppnm
            case "PPNT": .ppnt
            case "PPPH": .ppph
            case "PPPI": .pppi
            case "PPPM": .pppm
            case "PPQC": .ppqc
            case "PPRE": .ppre
            case "PPRF": .pprf
            case "PPRR": .pprr
            case "PPS0": .pps0
            case "PPS1": .pps1
            case "PPS2": .pps2
            case "PPS3": .pps3
            case "PPS4": .pps4
            case "PPS5": .pps5
            case "PPS6": .pps6
            case "PPSC": .ppsc
            case "PPSD": .ppsd
            case "PPSE": .ppse
            case "PPTE": .ppte
            case "PPTF": .pptf
            case "PPTI": .ppti
            case "PPTR": .pptr
            case "PPTT": .pptt
            case "PPTV": .pptv
            case "PPUA": .ppua
            case "PPUC": .ppuc
            case "PPUE": .ppue
            case "PPUI": .ppui
            case "PPUP": .ppup
            case "PPUR": .ppur
            case "PPVC": .ppvc
            case "PPVE": .ppve
            case "PPVT": .ppvt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._0000: "0000"
        case ._00N7: "00N7"
        case ._0100: "0100"
        case ._0390: "0390"
        case ._0500: "0500"
        case ._0580: "0580"
        case ._0800: "0800"
        case ._0880: "0880"
        case ._0890: "0890"
        case ._0960: "0960"
        case ._0R00: "0R00"
        case ._1000: "1000"
        case ._10Br: "10BR"
        case ._1300: "1300"
        case ._1310: "1310"
        case ._1312: "1312"
        case ._1317: "1317"
        case ._1320: "1320"
        case ._1330: "1330"
        case ._1335: "1335"
        case ._1340: "1340"
        case ._1350: "1350"
        case ._1352: "1352"
        case ._1360: "1360"
        case ._1370: "1370"
        case ._1380: "1380"
        case ._1382: "1382"
        case ._1384: "1384"
        case ._1390: "1390"
        case ._1393: "1393"
        case ._5100: "5100"
        case ._5110: "5110"
        case ._5120: "5120"
        case ._5130: "5130"
        case ._5135: "5135"
        case ._5140: "5140"
        case ._5150: "5150"
        case ._5160: "5160"
        case ._5170: "5170"
        case ._5180: "5180"
        case ._5190: "5190"
        case ._5200: "5200"
        case ._5210: "5210"
        case ._5400: "5400"
        case ._5500: "5500"
        case ._5650: "5650"
        case ._5700: "5700"
        case ._5710: "5710"
        case ._5800: "5800"
        case ._5900: "5900"
        case ._5910: "5910"
        case ._5920: "5920"
        case ._5930: "5930"
        case ._5950: "5950"
        case ._6300: "6300"
        case ._7600: "7600"
        case ._7700: "7700"
        case ._7710: "7710"
        case ._7800: "7800"
        case ._7900: "7900"
        case ._8000: "8000"
        case ._8010: "8010"
        case ._8020: "8020"
        case ._8030: "8030"
        case ._8100: "8100"
        case ._8110: "8110"
        case ._8220: "8220"
        case ._9100: "9100"
        case ._9500: "9500"
        case ._9510: "9510"
        case ._9520: "9520"
        case ._9530: "9530"
        case ._9540: "9540"
        case ._9600: "9600"
        case .pcnr: "PCNR"
        case .pcvv: "PCVV"
        case .pp06: "PP06"
        case .pprn: "PPRN"
        case .ppad: "PPAD"
        case .ppab: "PPAB"
        case .ppae: "PPAE"
        case .ppag: "PPAG"
        case .ppai: "PPAI"
        case .ppar: "PPAR"
        case .ppau: "PPAU"
        case .ppav: "PPAV"
        case .ppax: "PPAX"
        case .ppbg: "PPBG"
        case .ppc2: "PPC2"
        case .ppce: "PPCE"
        case .ppco: "PPCO"
        case .ppcr: "PPCR"
        case .ppct: "PPCT"
        case .ppcu: "PPCU"
        case .ppd3: "PPD3"
        case .ppdc: "PPDC"
        case .ppdi: "PPDI"
        case .ppdv: "PPDV"
        case .ppdt: "PPDT"
        case .ppef: "PPEF"
        case .ppel: "PPEL"
        case .pper: "PPER"
        case .ppex: "PPEX"
        case .ppfe: "PPFE"
        case .ppfi: "PPFI"
        case .ppfr: "PPFR"
        case .ppfv: "PPFV"
        case .ppgr: "PPGR"
        case .pph1: "PPH1"
        case .ppif: "PPIF"
        case .ppii: "PPII"
        case .ppim: "PPIM"
        case .ppit: "PPIT"
        case .pplr: "PPLR"
        case .ppls: "PPLS"
        case .ppmb: "PPMB"
        case .ppmc: "PPMC"
        case .ppmd: "PPMD"
        case .ppnc: "PPNC"
        case .ppnl: "PPNL"
        case .ppnm: "PPNM"
        case .ppnt: "PPNT"
        case .ppph: "PPPH"
        case .pppi: "PPPI"
        case .pppm: "PPPM"
        case .ppqc: "PPQC"
        case .ppre: "PPRE"
        case .pprf: "PPRF"
        case .pprr: "PPRR"
        case .pps0: "PPS0"
        case .pps1: "PPS1"
        case .pps2: "PPS2"
        case .pps3: "PPS3"
        case .pps4: "PPS4"
        case .pps5: "PPS5"
        case .pps6: "PPS6"
        case .ppsc: "PPSC"
        case .ppsd: "PPSD"
        case .ppse: "PPSE"
        case .ppte: "PPTE"
        case .pptf: "PPTF"
        case .ppti: "PPTI"
        case .pptr: "PPTR"
        case .pptt: "PPTT"
        case .pptv: "PPTV"
        case .ppua: "PPUA"
        case .ppuc: "PPUC"
        case .ppue: "PPUE"
        case .ppui: "PPUI"
        case .ppup: "PPUP"
        case .ppur: "PPUR"
        case .ppvc: "PPVC"
        case .ppve: "PPVE"
        case .ppvt: "PPVT"
        case .other(let value): value
        }
    }
}

extension PayPal.ProcessorResponse.PaymentAdviceCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "01": ._01
            case "02": ._02
            case "03": ._03
            case "04": ._04
            case "21": ._21
            case "22": ._22
            case "24": ._24
            case "25": ._25
            case "26": ._26
            case "27": ._27
            case "28": ._28
            case "29": ._29
            case "30": ._30
            case "40": ._40
            case "43": ._43
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._01: "01"
        case ._02: "02"
        case ._03: "03"
        case ._04: "04"
        case ._21: "21"
        case ._22: "22"
        case ._24: "24"
        case ._25: "25"
        case ._26: "26"
        case ._27: "27"
        case ._28: "28"
        case ._29: "29"
        case ._30: "30"
        case ._40: "40"
        case ._43: "43"
        case .other(let value): value
        }
    }
}

extension PayPal.ProcessorResponse {
    public enum AvsCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case a
        case b
        case c
        case d
        case e
        case f
        case g
        case i
        case m
        case n
        case p
        case r
        case s
        case u
        case w
        case x
        case y
        case z
        case null
        case _0
        case _1
        case _2
        case _3
        case _4
        case other(String)
    }
}

extension PayPal.ProcessorResponse {
    public enum CvvCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case e
        case i
        case m
        case n
        case p
        case s
        case u
        case x
        case allOthers
        case _0
        case _1
        case _2
        case _3
        case _4
        case other(String)
    }
}

extension PayPal.ProcessorResponse {
    public enum ResponseCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _0000
        case _00N7
        case _0100
        case _0390
        case _0500
        case _0580
        case _0800
        case _0880
        case _0890
        case _0960
        case _0R00
        case _1000
        case _10Br
        case _1300
        case _1310
        case _1312
        case _1317
        case _1320
        case _1330
        case _1335
        case _1340
        case _1350
        case _1352
        case _1360
        case _1370
        case _1380
        case _1382
        case _1384
        case _1390
        case _1393
        case _5100
        case _5110
        case _5120
        case _5130
        case _5135
        case _5140
        case _5150
        case _5160
        case _5170
        case _5180
        case _5190
        case _5200
        case _5210
        case _5400
        case _5500
        case _5650
        case _5700
        case _5710
        case _5800
        case _5900
        case _5910
        case _5920
        case _5930
        case _5950
        case _6300
        case _7600
        case _7700
        case _7710
        case _7800
        case _7900
        case _8000
        case _8010
        case _8020
        case _8030
        case _8100
        case _8110
        case _8220
        case _9100
        case _9500
        case _9510
        case _9520
        case _9530
        case _9540
        case _9600
        case pcnr
        case pcvv
        case pp06
        case pprn
        case ppad
        case ppab
        case ppae
        case ppag
        case ppai
        case ppar
        case ppau
        case ppav
        case ppax
        case ppbg
        case ppc2
        case ppce
        case ppco
        case ppcr
        case ppct
        case ppcu
        case ppd3
        case ppdc
        case ppdi
        case ppdv
        case ppdt
        case ppef
        case ppel
        case pper
        case ppex
        case ppfe
        case ppfi
        case ppfr
        case ppfv
        case ppgr
        case pph1
        case ppif
        case ppii
        case ppim
        case ppit
        case pplr
        case ppls
        case ppmb
        case ppmc
        case ppmd
        case ppnc
        case ppnl
        case ppnm
        case ppnt
        case ppph
        case pppi
        case pppm
        case ppqc
        case ppre
        case pprf
        case pprr
        case pps0
        case pps1
        case pps2
        case pps3
        case pps4
        case pps5
        case pps6
        case ppsc
        case ppsd
        case ppse
        case ppte
        case pptf
        case ppti
        case pptr
        case pptt
        case pptv
        case ppua
        case ppuc
        case ppue
        case ppui
        case ppup
        case ppur
        case ppvc
        case ppve
        case ppvt
        case other(String)
    }
}

extension PayPal.ProcessorResponse {
    public enum PaymentAdviceCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _01
        case _02
        case _03
        case _04
        case _21
        case _22
        case _24
        case _25
        case _26
        case _27
        case _28
        case _29
        case _30
        case _40
        case _43
        case other(String)
    }
}
