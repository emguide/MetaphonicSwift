// MARK: - Consonant Encoders (S-Z)

extension Metaphone3Encoder {

    // MARK: - S Encoding

    func encodeS() {
        if encodeSkj() || encodeSpecialSw() || encodeSj() || encodeSilentFrenchSFinal() ||
           encodeSilentFrenchSInternal() || encodeIsl() || encodeStl() || encodeChristmas() ||
           encodeSthm() || encodeIsten() || encodeSugar() || encodeSh() || encodeSch() ||
           encodeSur() || encodeSu() || encodeSsio() || encodeSs() || encodeSia() ||
           encodeSio() || encodeAnglicisations() || encodeSc() || encodeSeiSuiSier() ||
           encodeSea() {
            return
        }

        metaphAdd("S")

        if stringAt(1, "S", "Z") && !stringAt(1, "SH") {
            index += 1
        }
    }

    func encodeSkj() -> Bool {
        if stringAt(0, "SKJO", "SKJU") && isVowelAt(3) {
            metaphAdd("X")
            index += 2
            return true
        }
        return false
    }

    func encodeSpecialSw() -> Bool {
        if index == 0 {
            if namesBeginningWithSwThatGetAltSv() {
                metaphAddStr("S", "SV")
                index += 1
                return true
            }
            if namesBeginningWithSwThatGetAltXV() {
                metaphAddStr("S", "XV")
                index += 1
                return true
            }
        }
        return false
    }

    func namesBeginningWithSwThatGetAltSv() -> Bool {
        return stringStart("SWANSON", "SWENSON", "SWINSON", "SWENSEN", "SWOBODA",
                          "SWIDERSKI", "SWARTHOUT", "SWEARENGIN")
    }

    func namesBeginningWithSwThatGetAltXV() -> Bool {
        return stringStart("SWART", "SWARTZ", "SWARTS", "SWIGER",
                          "SWITZER", "SWANGER", "SWIGERT", "SWIGART", "SWIHART",
                          "SWEITZER", "SWATZELL", "SWINDLER", "SWINEHART", "SWEARINGEN")
    }

    func encodeSj() -> Bool {
        if stringStart("SJ") {
            metaphAdd("X")
            index += 1
            return true
        }
        return false
    }

    func encodeSilentFrenchSFinal() -> Bool {
        if stringStart("LOUIS") && index == lastIndex {
            metaphAddAlt("S", nil)
            return true
        }

        if index == lastIndex &&
           ((stringStart("YVES", "ARKANSAS", "FRANCAIS", "CRUDITES", "BRUYERES",
                        "DESCARTES", "DESCHUTES", "DESCHAMPS", "DESROCHES", "DESCHENES",
                        "RENDEZVOUS", "CONTRETEMPS", "DESLAURIERS") ||
             stringExact("HORS") ||
             stringEnd("CAMUS", "YPRES",
                      "MESNES", "DEBRIS", "BLANCS", "INGRES", "CANNES",
                      "CHABLIS", "APROPOS", "JACQUES", "ELYSEES", "OEUVRES", "GEORGES", "DESPRES")) ||
            (stringAt(-2, "AI", "OI", "UI") && !stringStart("LOIS", "LUIS"))) {
            return true
        }
        return false
    }

    func encodeSilentFrenchSInternal() -> Bool {
        return stringAt(-2, "MESNES", "DESCHAM", "DESPRES", "DESROCH", "DESROSI", "DESJARD", "DESMARA",
                       "DESCHEN", "DESHOTE", "DESLAUR", "DESCARTES") ||
               stringAt(-5, "DUQUESNE", "DUCHESNE") ||
               stringAt(-3, "FRESNEL", "GROSVENOR") ||
               stringAt(-4, "LOUISVILLE") ||
               stringAt(-7, "BEAUCHESNE", "ILLINOISAN")
    }

    func encodeIsl() -> Bool {
        return (stringAt(-2, "LISL", "LYSL", "AISL") &&
                !stringAt(-3, "PAISLEY", "BAISLEY", "ALISLAM", "ALISLAH", "ALISLAA")) ||
               (index == 1 && (stringAt(-1, "ISLE", "ISLAN") && !stringAt(-1, "ISLEY", "ISLER")))
    }

    func encodeStl() -> Bool {
        if (stringAt(0, "STLE", "STLI") && !stringAt(2, "LESS", "LIKE", "LINE")) ||
           stringAt(-3, "THISTLY", "BRISTLY", "GRISTLY") ||
           stringAt(-1, "USCLE") {

            if stringStart("KRISTEN", "KRYSTLE", "CRYSTLE", "KRISTLE", "CHRISTENSEN", "CHRISTENSON") ||
               stringAt(-3, "FIRSTLING") ||
               stringAt(-2, "NESTLING", "WESTLING") {
                metaphAddStr("ST", "ST")
                index += 1
            } else {
                if encodeVowels && charAt(3, "E") && !charAt(4, "R") &&
                   !stringAt(3, "EY", "ETTE", "ETTA") {
                    metaphAddStr("SAL", "SAL")
                    flagAlInversion = true
                } else {
                    metaphAddStr("SL", "SL")
                }
                index += 2
            }
            return true
        }
        return false
    }

    func encodeChristmas() -> Bool {
        if stringAt(-4, "CHRISTMA") {
            metaphAddStr("SM", "SM")
            index += 2
            return true
        }
        return false
    }

    func encodeSthm() -> Bool {
        if stringAt(0, "STHM") {
            metaphAddStr("SM", "SM")
            index += 3
            return true
        }
        return false
    }

    func encodeIsten() -> Bool {
        if stringStart("CHRISTEN") {
            if rootOrInflections("CHRISTEN") || stringStart("CHRISTENDOM") {
                metaphAddStr("S", "ST")
            } else {
                metaphAddStr("ST", "ST")
            }
            index += 1
            return true
        }

        if stringAt(-2, "LISTEN", "RISTEN", "HASTEN", "FASTEN", "MUSTNT") || stringAt(-3, "MOISTEN") {
            metaphAdd("S")
            index += 1
            return true
        }

        return false
    }

    func encodeSugar() -> Bool {
        if stringAt(0, "SUGAR") {
            metaphAdd("X")
            return true
        }
        return false
    }

    func encodeSh() -> Bool {
        if stringAt(0, "SH") {
            if stringAt(-2, "CASHMERE") {
                metaphAdd("J")
                index += 1
                return true
            }

            if index > 0 &&
               (stringAtEnd(1, "HAP") ||
                stringAt(1, "HEIM", "HOEK", "HOLM", "HOLZ", "HOOD", "HEAD", "HEID",
                        "HAAR", "HORS", "HOLE", "HUND", "HELM", "HAWK", "HILL", "HEART", "HATCH", "HOUSE", "HOUND", "HONOR") ||
                stringAtEnd(2, "EAR") ||
                (stringAt(2, "ORN") && !stringAt(-2, "UNSHORN")) ||
                (stringAt(1, "HOUR") && !stringStart("ASHOUR", "BASHOUR", "MANSHOUR")) ||
                stringAt(2, "ARMON", "ONEST", "ALLOW", "OLDER", "OPPER", "EIMER",
                        "ANDLE", "ONOUR", "ABILLE", "UMANCE", "ABITUA")) {
                if !stringAt(-1, "S") {
                    metaphAdd("S")
                }
            } else {
                metaphAdd("X")
            }

            index += 1
            return true
        }
        return false
    }

    func encodeSch() -> Bool {
        if stringAt(1, "CH") {
            if index > 0 && (stringAt(3, "IEF", "EAT", "ANCE", "ARGE") || stringStart("ESCHEW")) {
                metaphAdd("S")
                return true
            }

            if (stringAt(3, "OO", "ER", "EN", "UY", "ED", "EM", "IA", "IZ", "IS", "OL") &&
                !stringAt(0, "SCHOLT", "SCHISL", "SCHERR")) ||
               stringAt(3, "ISZ") ||
               (stringAt(-1, "ESCHAT", "ASCHIN", "ASCHAL", "ISCHAE", "ISCHIA") &&
                !stringAt(-2, "FASCHING")) ||
               stringAtEnd(-1, "ESCHI") ||
               charAt(3, "Y") {

                if stringAt(3, "ER", "EN", "IS") &&
                   (index + 4 == lastIndex || stringAt(3, "ENK", "ENB", "IST")) {
                    metaphAddStr("X", "SK")
                } else {
                    metaphAddStr("SK", "SK")
                }
            } else {
                metaphAdd("X")
            }

            index += 2
            return true
        }
        return false
    }

    func encodeSur() -> Bool {
        if stringAt(1, "URE", "URA", "URY") {
            if index == 0 || stringAt(-1, "N", "K") || stringAt(-2, "NO") {
                metaphAdd("X")
            } else {
                metaphAdd("J")
            }
            advanceCounter(1, 0)
            return true
        }
        return false
    }

    func encodeSu() -> Bool {
        if stringAt(1, "UO", "UA") && index != 0 {
            if stringAt(-1, "RSUA") {
                metaphAdd("S")
            } else if isVowelAt(-1) {
                metaphAddAlt("J", "S")
            } else {
                metaphAddAlt("X", "S")
            }
            advanceCounter(2, 0)
            return true
        }
        return false
    }

    func encodeSsio() -> Bool {
        if stringAt(1, "SION") {
            if stringAt(-2, "CI") {
                metaphAdd("J")
            } else if isVowelAt(-1) {
                metaphAdd("X")
            }
            advanceCounter(3, 1)
            return true
        }
        return false
    }

    func encodeSs() -> Bool {
        if stringAt(-1, "USSIA", "ESSUR", "ISSUR", "ISSUE", "ESSIAN", "ASSURE", "ASSURA", "ISSUAB", "ISSUAN", "ASSIUS") {
            metaphAdd("X")
            advanceCounter(2, 1)
            return true
        }
        return false
    }

    func encodeSia() -> Bool {
        if stringAt(-2, "CHSIA") || stringAt(-1, "RSIAL") {
            metaphAdd("X")
            advanceCounter(2, 0)
            return true
        }

        if (stringAtStart(-3, "ALESIA", "ALYSIA", "ALISIA", "STASIA") && !stringStart("ANASTASIA")) ||
           stringAt(-5, "THERESIA", "DIONYSIAN") {
            metaphAddAlt("X", "S")
            advanceCounter(2, 0)
            return true
        }

        if stringAtEnd(0, "SIA", "SIAN") || stringAt(-5, "AMBROSIAL") {
            if (isVowelAt(-1) || stringAt(-1, "R")) &&
               !(stringStart("JAMES", "NICOS", "PEGAS", "PEPYS",
                            "HOBBES", "HOLMES", "JAQUES", "KEYNES",
                            "MALTHUS", "HOMOOUS", "MAGLEMOS", "HOMOIOUS",
                            "LEVALLOIS", "TARDENOIS") || stringAt(-4, "ALGES")) {
                metaphAdd("J")
            } else {
                metaphAdd("S")
            }
            advanceCounter(1, 0)
            return true
        }
        return false
    }

    func encodeSio() -> Bool {
        if stringStart("SIOBHAN") {
            metaphAdd("X")
            advanceCounter(2, 0)
            return true
        }
        if stringAt(1, "ION") {
            if isVowelAt(-1) || stringAt(-2, "ER", "UR") {
                metaphAdd("J")
            } else {
                metaphAdd("X")
            }
            advanceCounter(2, 0)
            return true
        }
        return false
    }

    func encodeAnglicisations() -> Bool {
        if stringAtStart(0, "SM", "SN", "SL") || stringAt(1, "Z") {
            metaphAddAlt("S", "X")
            if stringAt(1, "Z") {
                index += 1
            }
            return true
        }
        return false
    }

    func encodeSc() -> Bool {
        if stringAt(0, "SC") {
            if stringAt(-2, "VISCOUNT") {
                return true
            }

            if stringAt(2, "I", "E", "Y") {
                if stringAt(2, "IUT", "IOUS") || stringAt(-2, "FASCIS") ||
                   stringAt(-3, "CONSCIEN", "CRESCEND", "CONSCION") || stringAt(-4, "OMNISCIEN") {
                    metaphAdd("X")
                } else if stringAt(0, "SCIVV", "SCIRO", "SCIPIO", "SCEPTIC", "SCEPSIS") ||
                          stringAt(-2, "PISCITELLI") {
                    metaphAddStr("SK", "SK")
                } else {
                    metaphAdd("S")
                }
                index += 1
                return true
            }

            metaphAddStr("SK", "SK")
            index += 1
            return true
        }
        return false
    }

    func encodeSeiSuiSier() -> Bool {
        if stringAtEnd(-3, "NAUSEA") ||
           stringAt(-2, "CASUI") ||
           (stringAt(-1, "OSIER", "ASIER") &&
            !(stringStart("OSIER", "EASIER") || stringAt(-2, "ROSIER", "MOSIER"))) {
            metaphAddAlt("J", "X")
            advanceCounter(2, 0)
            return true
        }
        return false
    }

    func encodeSea() -> Bool {
        if stringExact("SEAN") || (stringAt(-3, "NAUSEO") && !stringAt(-3, "NAUSEAT")) {
            metaphAdd("X")
            advanceCounter(2, 0)
            return true
        }
        return false
    }

    // MARK: - T Encoding

    func encodeT() {
        if encodeTInitial() || encodeTch() || encodeSilentFrenchT() ||
           encodeTunTulTuaTuo() || encodeTueTeuTeouTulTie() || encodeTurTiuSuffixes() ||
           encodeTi() || encodeTient() || encodeTsch() || encodeTzsch() ||
           encodeThPronouncedSeparately() || encodeTth() || encodeTh() {
            return
        }

        if stringAt(1, "T", "D") {
            index += 1
        }
        metaphAdd("T")
    }

    func encodeTInitial() -> Bool {
        if index == 0 {
            if stringAt(1, "SAR", "ZAR") {
                return true
            }

            if stringExact("TSO", "TSA", "TSU", "TSAO", "TSAI", "TSING", "TSANG") {
                metaphAdd("X")
                advanceCounter(2, 1)
                return true
            }

            if charNextIs("S") && isVowelAt(2) {
                metaphAddStr("TS", "S")
                advanceCounter(2, 1)
                return true
            }

            if charNextIs("J") {
                metaphAdd("X")
                advanceCounter(2, 1)
                return true
            }

            if stringExact("THU") || stringAt(1, "HAI", "HUY", "HAO", "HYME", "HYMY", "HANH", "HERES") {
                metaphAdd("T")
                advanceCounter(2, 1)
                return true
            }
        }
        return false
    }

    func encodeTch() -> Bool {
        if stringAt(1, "CH") {
            metaphAdd("X")
            index += 2
            return true
        }
        return false
    }

    func encodeSilentFrenchT() -> Bool {
        return (stringAtEnd(-4, "MONET", "GENET", "CHAUT") ||
                stringAt(-2, "POTPOURRI") ||
                stringAt(-3, "MORTGAGE", "BOATSWAIN") ||
                stringAt(-4, "BERET", "BIDET", "FILET", "DEBUT", "DEPOT", "PINOT", "TAROT") ||
                stringAt(-5, "BALLET", "BUFFET", "CACHET", "CHALET", "ESPRIT", "RAGOUT", "GOULET", "CHABOT", "BENOIT") ||
                stringAt(-6, "GOURMET", "BOUQUET", "CROCHET", "CROQUET", "PARFAIT", "PINCHOT", "CABARET", "PARQUET", "RAPPORT", "TOUCHET", "COURBET", "DIDEROT") ||
                stringAt(-7, "ENTREPOT", "CABERNET", "DUBONNET", "MASSENET", "MUSCADET", "RICOCHET", "ESCARGOT") ||
                stringAt(-8, "SOBRIQUET", "CABRIOLET", "CASSOULET", "OUBRIQUET", "CAMEMBERT")) &&
               !stringAt(1, "AN", "RY", "IC", "OM", "IN")
    }

    func encodeTunTulTuaTuo() -> Bool {
        if stringAt(-3, "FORTUN") ||
           (stringAt(0, "TUL") && isVowelAt(-1) && isVowelAt(3)) ||
           stringAt(-2, "BITUA", "BITUE") ||
           (index > 1 && stringAt(0, "TUA", "TUO")) {
            metaphAddAlt("X", "T")
            return true
        }
        return false
    }

    func encodeTueTeuTeouTulTie() -> Bool {
        if stringAt(1, "UENT") ||
           stringAt(-4, "RIGHTEOUS") ||
           stringAt(-3, "STATUTE", "AMATEUR", "STATUTOR") ||
           stringAt(-1, "NTULE", "NTULA", "STULE", "STULA", "STEUR") ||
           stringAtEnd(0, "TUE") ||
           stringAt(0, "TUENC") ||
           stringAtEnd(0, "TIENCE") {
            metaphAddAlt("X", "T")
            advanceCounter(1, 0)
            return true
        }
        return false
    }

    func encodeTurTiuSuffixes() -> Bool {
        if index > 0 && stringAt(1, "URE", "URA", "URI", "URY", "URO", "IUS") {
            if (stringAtEnd(1, "URA", "URO") && !stringAt(-3, "VENTURA")) ||
               stringAt(1, "URIA") {
                metaphAdd("T")
            } else {
                metaphAddAlt("X", "T")
            }
            advanceCounter(1, 0)
            return true
        }
        return false
    }

    func encodeTi() -> Bool {
        if (stringAt(1, "IO") && !stringAt(-1, "ETIOL")) ||
           stringAt(1, "IAL") ||
           stringAt(-1, "RTIUM", "ATIUM") ||
           ((stringAt(1, "IAN") && index > 0) &&
            !(stringAt(-4, "FAUSTIAN") || stringAt(-5, "PROUSTIAN") ||
              stringAt(-2, "TATIANA") || stringAt(-3, "KANTIAN", "GENTIAN") ||
              stringAt(-8, "ROOSEVELTIAN")) ||
            (stringAtEnd(0, "TIA") &&
             !(stringAt(-3, "HESTIA", "MASTIA") ||
               stringAt(-2, "OSTIA") || stringStart("TIA") ||
               stringAt(-5, "IZVESTIA"))) ||
            stringAt(1, "IATE", "IATI", "IABL", "IATO", "IARY") ||
            stringAt(-5, "CHRISTIAN")) {

            if stringAtStart(-2, "ANTI") || stringStart("PATIO", "PITIA", "DUTIA") {
                metaphAdd("T")
            } else if stringAt(-4, "EQUATION") {
                metaphAdd("J")
            } else if stringAt(0, "TION") {
                metaphAdd("X")
            } else if stringStart("KATIA", "LATIA") {
                metaphAddAlt("T", "X")
            } else {
                metaphAddAlt("X", "T")
            }
            advanceCounter(2, 0)
            return true
        }
        return false
    }

    func encodeTient() -> Bool {
        if stringAt(1, "IENT") {
            metaphAddAlt("X", "T")
            advanceCounter(2, 0)
            return true
        }
        return false
    }

    func encodeTsch() -> Bool {
        if stringAt(0, "TSCH") && !stringAt(-3, "WELT", "KLAT", "FEST") {
            metaphAdd("X")
            index += 3
            return true
        }
        return false
    }

    func encodeTzsch() -> Bool {
        if stringAt(0, "TZSCH") {
            metaphAdd("X")
            index += 4
            return true
        }
        return false
    }

    func encodeThPronouncedSeparately() -> Bool {
        if (index > 0 && stringAt(1, "HOOD", "HEAD", "HEID", "HAND", "HILL", "HOLD", "HAWK", "HEAP", "HERD",
                                  "HOLE", "HOOK", "HUNT", "HUMO", "HAUS", "HOFF", "HARD") &&
            !stringAt(-3, "SOUTH", "NORTH")) ||
           stringAt(1, "HOUSE", "HEART", "HASTE", "HYPNO", "HEQUE") ||
           (stringAtEnd(1, "HALL") && !stringAt(-3, "SOUTH", "NORTH")) ||
           (stringAtEnd(1, "HAM") && !stringStart("GOTHAM", "WITHAM", "LATHAM", "BENTHAM", "WALTHAM", "WORTHAM", "GRANTHAM")) ||
           (stringAt(1, "HATCH") && !(index == 0 || stringAt(-2, "UNTHATCH"))) ||
           stringAt(-3, "GOETHE", "WARTHOG") ||
           stringAt(-2, "ESTHER", "NATHALIE") {

            if stringAt(-3, "POSTHUM") {
                metaphAdd("X")
            } else {
                metaphAdd("T")
            }
            index += 1
            return true
        }
        return false
    }

    func encodeTth() -> Bool {
        if stringAt(0, "TTH") {
            if stringAt(-2, "MATTH") {
                metaphAdd("0")
            } else {
                metaphAddStr("T0", "T0")
            }
            index += 2
            return true
        }
        return false
    }

    func encodeTh() -> Bool {
        if stringAt(0, "TH") {
            if stringAt(-3, "CLOTHES") {
                index += 2
                return true
            }

            if stringAt(2, "OMAS", "OMPS", "OMPK", "OMSO", "OMSE", "AMES", "OVEN", "OFEN", "ILDA", "ILDE") ||
               stringExact("THOM", "THOMS") ||
               stringStart("SCH", "VAN ", "VON ") {
                metaphAdd("T")
            } else {
                if stringStart("SM") {
                    metaphAddAlt("0", "T")
                } else {
                    metaphAdd("0")
                }
            }
            index += 1
            return true
        }
        return false
    }

    // MARK: - V Encoding

    func encodeV() {
        if charNextIs("V") {
            index += 1
        }
        metaphAddExactApprox("V", "F")
    }

    // MARK: - W Encoding

    func encodeW() {
        if encodeSilentWAtBeginning() || encodeWitzWicz() || encodeWr() ||
           encodeInitialWVowel() || encodeWh() || encodeEasternEuropeanW() {
            return
        }

        if encodeVowels && stringAtEnd(0, "WE") {
            metaphAdd("A")
        }
    }

    func encodeSilentWAtBeginning() -> Bool {
        return stringAtStart(0, "WR")
    }

    func encodeWitzWicz() -> Bool {
        if stringAtEnd(0, "WICZ", "WITZ") {
            if encodeVowels {
                if primaryBuffer.last == "A" {
                    metaphAddStr("TS", "FAX")
                } else {
                    metaphAddStr("ATS", "FAX")
                }
            } else {
                metaphAddStr("TS", "FX")
            }
            index += 3
            return true
        }
        return false
    }

    func encodeWr() -> Bool {
        if stringAt(0, "WR") {
            metaphAdd("R")
            index += 1
            return true
        }
        return false
    }

    func encodeInitialWVowel() -> Bool {
        if index == 0 && isVowelAt(1) {
            // Witter should match Vitter
            if germanicOrSlavicNameBeginningWithW() {
                if encodeVowels {
                    metaphAddExactApproxAlt("A", "VA", "A", "FA")
                } else {
                    metaphAddExactApproxAlt("A", "V", "A", "F")
                }
            } else {
                metaphAdd("A")
            }
            index = skipVowels(index + 1)
            return true
        }
        return false
    }

    func germanicOrSlavicNameBeginningWithW() -> Bool {
        return stringStart("WEE", "WIX", "WAX",
            "WOLF", "WEIS", "WAHL", "WALZ", "WEIL", "WERT", "WINE", "WILK", "WALT", "WOLL",
            "WADA", "WULF", "WEHR", "WURM", "WYSE", "WENZ", "WIRT", "WOLK", "WEIN", "WYSS", "WASS", "WANN",
            "WINT", "WINK", "WILE", "WIKE", "WIER", "WELK", "WISE",
            "WIRTH", "WIESE", "WITTE", "WENTZ", "WOLFF", "WENDT", "WERTZ", "WILKE", "WALTZ",
            "WEISE", "WOOLF", "WERTH", "WEESE", "WURTH", "WINES", "WARGO", "WIMER", "WISER", "WAGER",
            "WILLE", "WILDS", "WAGAR", "WERTS", "WITTY", "WIENS", "WIEBE", "WIRTZ", "WYMER", "WULFF",
            "WIBLE", "WINER", "WIEST", "WALKO", "WALLA", "WEBRE", "WEYER", "WYBLE", "WOMAC", "WILTZ",
            "WURST", "WOLAK", "WELKE", "WEDEL", "WEIST", "WYGAN", "WUEST", "WEISZ", "WALCK", "WEITZ",
            "WYDRA", "WANDA", "WILMA", "WEBER",
            "WETZEL", "WEINER", "WENZEL", "WESTER", "WALLEN", "WENGER", "WALLIN", "WEILER",
            "WIMMER", "WEIMER", "WYRICK", "WEGNER", "WINNER", "WESSEL", "WILKIE", "WEIGEL", "WOJCIK",
            "WENDEL", "WITTER", "WIENER", "WEISER", "WEXLER", "WACKER", "WISNER", "WITMER", "WINKLE",
            "WELTER", "WIDMER", "WITTEN", "WINDLE", "WASHER", "WOLTER", "WILKEY", "WIDNER", "WARMAN",
            "WEYANT", "WEIBEL", "WANNER", "WILKEN", "WILTSE", "WARNKE", "WALSER", "WEIKEL", "WESNER",
            "WITZEL", "WROBEL", "WAGNON", "WINANS", "WENNER", "WOLKEN", "WILNER", "WYSONG", "WYCOFF",
            "WUNDER", "WINKEL", "WIDMAN", "WELSCH", "WEHNER", "WEIGLE", "WETTER", "WUNSCH", "WHITTY",
            "WAXMAN", "WILKER", "WILHAM", "WITTIG", "WITMAN", "WESTRA", "WEHRLE", "WASSER", "WILLER",
            "WEGMAN", "WARFEL", "WYNTER", "WERNER", "WAGNER", "WISSER",
            "WISEMAN", "WINKLER", "WILHELM", "WELLMAN", "WAMPLER", "WACHTER", "WALTHER",
            "WYCKOFF", "WEIDNER", "WOZNIAK", "WEILAND", "WILFONG", "WIEGAND", "WILCHER", "WIELAND",
            "WILDMAN", "WALDMAN", "WORTMAN", "WYSOCKI", "WEIDMAN", "WITTMAN", "WIDENER", "WOLFSON",
            "WENDELL", "WEITZEL", "WILLMAN", "WALDRUP", "WALTMAN", "WALCZAK", "WEIGAND", "WESSELS",
            "WIDEMAN", "WOLTERS", "WIREMAN", "WILHOIT", "WEGENER", "WOTRING", "WINGERT", "WIESNER",
            "WAYMIRE", "WHETZEL", "WENTZEL", "WINEGAR", "WESTMAN", "WYNKOOP", "WALLICK", "WURSTER",
            "WINBUSH", "WILBERT", "WALLACH", "WYNKOOP", "WALLICK", "WURSTER", "WINBUSH", "WILBERT",
            "WALLACH", "WEISSER", "WEISNER", "WINDERS", "WILLMON", "WILLEMS", "WIERSMA", "WACHTEL",
            "WARNICK", "WEIDLER", "WALTRIP", "WHETSEL", "WHELESS", "WELCHER", "WALBORN", "WILLSEY",
            "WEINMAN", "WAGAMAN", "WOMMACK", "WINGLER", "WINKLES", "WIEDMAN", "WHITNER", "WOLFRAM",
            "WARLICK", "WEEDMAN", "WHISMAN", "WINLAND", "WEESNER", "WARTHEN", "WETZLER", "WENDLER",
            "WALLNER", "WOLBERT", "WITTMER", "WISHART", "WILLIAM",
            "WESTPHAL", "WICKLUND", "WEISSMAN", "WESTLUND", "WOLFGANG", "WILLHITE", "WEISBERG",
            "WALRAVEN", "WOLFGRAM", "WILHOITE", "WECHSLER", "WENDLING", "WESTBERG", "WENDLAND", "WININGER",
            "WHISNANT", "WESTRICK", "WESTLING", "WESTBURY", "WEITZMAN", "WEHMEYER", "WEINMANN", "WISNESKI",
            "WHELCHEL", "WEISHAAR", "WAGGENER", "WALDROUP", "WESTHOFF", "WIEDEMAN", "WASINGER", "WINBORNE",
            "WHISENANT", "WEINSTEIN", "WESTERMAN", "WASSERMAN", "WITKOWSKI", "WEINTRAUB",
            "WINKELMAN", "WINKFIELD", "WANAMAKER", "WIECZOREK", "WIECHMANN", "WOJTOWICZ", "WALKOWIAK",
            "WEINSTOCK", "WILLEFORD", "WARKENTIN", "WEISINGER", "WINKLEMAN", "WILHEMINA",
            "WISNIEWSKI", "WUNDERLICH", "WHISENHUNT", "WEINBERGER", "WROBLEWSKI", "WAGUESPACK",
            "WEISGERBER", "WESTERVELT", "WESTERLUND", "WASILEWSKI", "WILDERMUTH", "WESTENDORF",
            "WESOLOWSKI", "WEINGARTEN", "WINEBARGER", "WESTERBERG", "WANNAMAKER", "WEISSINGER",
            "WALDSCHMIDT", "WEINGARTNER", "WINEBRENNER",
            "WOLFENBARGER", "WOJCIECHOWSKI")
    }

    func encodeWh() -> Bool {
        if stringAt(0, "WH") {
            // Cases where it is pronounced as H e.g. 'who', 'whole'
            if charAt(2, "O") && !stringAt(2, "OA", "OP", "OOP", "OMP", "ORL", "ORT", "OOSH") {
                metaphAdd("H")
                advanceCounter(2, 1)
                return true
            }

            // Combining forms, e.g. 'hollowhearted', 'rawhide'
            if stringAt(2, "IDE", "ARD", "EAD", "AWK", "ERD", "OOK", "AND", "OLE", "OOD",
                       "EART", "OUSE", "OUND", "AMMER") {
                metaphAdd("H")
                index += 1
                return true
            }

            if index == 0 {
                metaphAdd("A")
                index = skipVowels(index + 2)
                return true
            }

            index += 1
            return true
        }
        return false
    }

    func encodeEasternEuropeanW() -> Bool {
        if ((index == lastIndex && isVowelAt(-1)) ||
            stringAt(-1, "EWSKI", "EWSKY", "OWSKI", "OWSKY") ||
            (stringAt(0, "WICZ", "WITZ") && index + 3 == lastIndex) ||
            stringAt(-1, "AWICZ", "AWITZ", "OWICZ", "OWICZ", "OWICZ", "IWICZ", "IWITZ", "IWITZ")) &&
           !stringStart("SCH") {
            metaphAddAlt(nil, "V")
            index += 1
            return true
        }
        return false
    }

    // MARK: - X Encoding

    func encodeX() {
        if encodeInitialX() || encodeGreekX() || encodeXSpecialCases() || encodeXToH() || encodeXVowel() {
            return
        }

        if !stringAt(-3, "LUXURY") && !stringAt(-2, "UXURIOUS") {
            metaphAddStr("KS", "KS")
        }

        if charNextIs("X") {
            index += 1
        }
    }

    func encodeInitialX() -> Bool {
        // Current Chinese Pinyin spelling
        if stringStart("XU", "XIA", "XIO", "XIE") {
            metaphAdd("X")
            return true
        }

        if index == 0 {
            metaphAdd("S")
            return true
        }
        return false
    }

    func encodeGreekX() -> Bool {
        if stringAt(-2, "SYNAXIS", "NINXES", "PHENIX", "CRUXES", "CALIX") ||
           stringAt(-3, "COAXES", "HYRAXES", "INDEXES") ||
           stringAt(-4, "CARFIXES", "AFLATOXIN") {
            metaphAddStr("KS", "KS")
            return true
        }
        return false
    }

    func encodeXSpecialCases() -> Bool {
        if stringAt(-2, "LUXUR") {
            metaphAddExactApprox("GJ", "KJ")
            return true
        }

        if stringStart("TEXEIRA", "TEIXEIRA") {
            metaphAdd("X")
            return true
        }
        return false
    }

    func encodeXToH() -> Bool {
        if stringAt(-2, "OAXACA") || stringAt(-3, "QUIXOTE") {
            metaphAdd("H")
            return true
        }
        return false
    }

    func encodeXVowel() -> Bool {
        if stringAt(1, "UA", "UE", "UO") {
            metaphAddStr("KW", "KW")
            advanceCounter(2, 1)
            return true
        }
        return false
    }

    // MARK: - Z Encoding

    func encodeZ() {
        if encodeZz() || encodeZuZierZs() || encodeFrenchEz() || encodeGermanZ() || encodeZh() {
            return
        }

        metaphAdd("S")

        if charNextIs("Z") {
            index += 1
        }
    }

    func encodeZz() -> Bool {
        if charNextIs("Z") {
            if stringAt(-2, "PIZZA", "MOZZARELLA", "PIZZICATO", "PIAZZA", "PIZZERIA") ||
               stringAt(-4, "MUEZZIN") ||
               (stringAtEnd(0, "ZZA", "ZZO", "ZZI") && (input.count > 6 || (input.count == 6 && isVowelAt(-3)))) {
                metaphAddStr("TS", "S")
            } else {
                metaphAdd("S")
            }
            index += 1
            return true
        }
        return false
    }

    func encodeZuZierZs() -> Bool {
        if (index == 1 && stringAt(-1, "AZURE")) ||
           (stringAt(0, "ZIER") && !stringAt(-2, "CRAZIER", "GLAZIER", "FRAZIER", "BRAZIER")) ||
           stringAtEnd(0, "ZIER") ||
           stringAt(-1, "AZUR") {
            metaphAddAlt("J", "S")
            advanceCounter(1, 0)
            return true
        }
        return false
    }

    func encodeFrenchEz() -> Bool {
        if (index == lastIndex && stringAt(-3, "CHEZ")) ||
           stringAt(-5, "RENDEZ") {
            return true
        }
        return false
    }

    func encodeGermanZ() -> Bool {
        if stringExact("NAZI") ||
           stringAt(-2, "NAZIFY", "MOZART") ||
           stringAt(-3, "HOLZ", "HERZ", "MERZ", "FITZ", "HERZOG") ||
           (stringAt(-3, "GANZ") && !isVowelAt(1)) ||
           stringAt(-4, "STOLZ", "PRINZ", "VENEZIA") ||
           // German words containing "sch" but not schlimazel, schmooze
           (stringContains("SCH") && !stringEnd("IZE", "OZE", "ZEL")) ||
           (index > 0 && stringAt(0, "ZEIT")) ||
           stringAt(-3, "WEIZ") {

            if index > 0 && charAt(-1, "T") {
                metaphAdd("S")
            } else {
                metaphAddStr("TS", "TS")
            }
            return true
        }
        return false
    }

    func encodeZh() -> Bool {
        if charNextIs("H") {
            metaphAdd("J")
            index += 1
            return true
        }
        return false
    }
}
