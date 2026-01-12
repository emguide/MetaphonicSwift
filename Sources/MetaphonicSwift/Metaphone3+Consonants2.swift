// MARK: - Consonant Encoders (H-Z)

extension Metaphone3Encoder {

    // MARK: - H Encoding

    func encodeH() {
        if encodeInitialSilentH() || encodeInitialHs() ||
           encodeInitialHuHw() || encodeNonInitialSilentH() {
            return
        }
        _ = encodeHPronounced()
    }

    func encodeInitialSilentH() -> Bool {
        if stringAt(1, "OUR", "ERB", "EIR", "ONOR", "ONOUR", "ONEST") {
            if stringAtStart(0, "HERB") {
                if encodeVowels {
                    metaphAddStr("HA", "A")
                } else {
                    metaphAddAlt("H", "A")
                }
            } else if index == 0 || encodeVowels {
                metaphAdd("A")
            }
            index = skipVowels(index + 1)
            return true
        }
        return false
    }

    func encodeInitialHs() -> Bool {
        if stringAtStart(0, "HS") {
            metaphAdd("X")
            index += 1
            return true
        }
        return false
    }

    func encodeInitialHuHw() -> Bool {
        if stringStart("HUA", "HUE", "HWA") && !stringAt(0, "HUEY") {
            metaphAdd("A")
            if !encodeVowels {
                index += 2
            } else {
                index += 1
                while isVowelAt(0) || charAt(0, "W") {
                    index += 1
                }
                index -= 1
            }
            return true
        }
        return false
    }

    func encodeNonInitialSilentH() -> Bool {
        if stringAt(-2, "NIHIL", "VEHEM", "LOHEN", "NEHEM", "MAHON", "MAHAN", "COHEN", "GAHAN") ||
           stringAt(-3, "TOUHY", "GRAHAM", "PROHIB", "FRAHER", "TOOHEY", "TOUHEY") ||
           stringStart("CHIHUAHUA") {
            if encodeVowels {
                index += 1
            } else {
                index = skipVowels(index + 1)
            }
            return true
        }
        return false
    }

    func encodeHPronounced() -> Bool {
        if ((index == 0 || isVowelAt(-1) || (index > 0 && charAt(-1, "W"))) && isVowelAt(1)) ||
           (charNextIs("H") && isVowelAt(2)) {
            metaphAdd("H")
            advanceCounter(1, 0)
            return true
        }
        return false
    }

    // MARK: - J Encoding

    func encodeJ() {
        if encodeSpanishJ() || encodeSpanishOjUj() {
            return
        }

        if index == 0 {
            if encodeGermanJ() {
                return
            } else if encodeJToJ() {
                return
            }
        } else {
            if encodeSpanishJ2() {
                return
            } else if !encodeJAsVowel() {
                metaphAdd("J")
            }

            if charNextIs("J") {
                index += 1
            }
        }
    }

    func encodeSpanishJ() -> Bool {
        if (stringAt(1, "UAN", "ACI", "ALI", "EFE", "ICA", "IME", "OAQ", "UAR") &&
            !stringAt(0, "JIMERSON", "JIMERSEN")) ||
           stringAtEnd(1, "OSE") ||
           stringAt(1, "EREZ", "UNTA", "AIME", "AVIE", "AVIA", "IMINEZ", "ARAMIL") ||
           stringAtEnd(-2, "MEJIA") ||
           stringAt(-2, "TEJED", "TEJAD", "LUJAN", "FAJAR", "BEJAR", "BOJOR", "CAJIG",
                   "DEJAS", "DUJAR", "DUJAN", "MIJAR", "MEJOR", "NAJAR",
                   "NOJOS", "RAJED", "RIJAL", "REJON", "TEJAN", "UIJAN") ||
           stringAt(-3, "ALEJANDR", "GUAJARDO", "TRUJILLO") ||
           (stringAt(-2, "RAJAS") && index > 2) ||
           (stringAt(-2, "MEJIA") && !stringAt(-2, "MEJIAN")) ||
           stringAt(-1, "OJEDA") ||
           stringAt(-3, "LEIJA", "MINJA", "VIAJES", "GRAJAL") ||
           stringAt(0, "JAUREGUI") ||
           stringAt(-4, "HINOJOSA") ||
           stringStart("SAN ") ||
           ((index + 1 == lastIndex) && charAt(1, "O") && !stringStart("TOJO", "BANJO", "MARYJO")) {

            if !(stringAt(0, "JUAN") || stringAt(0, "JOAQ")) {
                metaphAdd("H")
            } else if index == 0 {
                metaphAdd("A")
            }
            advanceCounter(1, 0)
            return true
        }

        if stringAt(1, "ORGE", "ULIO", "ESUS") && !stringStart("JORGEN") {
            if stringAtEnd(1, "ORGE") {
                if encodeVowels {
                    metaphAddStr("JARJ", "HARHA")
                } else {
                    metaphAddStr("JRJ", "HRH")
                }
                advanceCounter(4, 4)
                return true
            }
            metaphAddAlt("J", "H")
            advanceCounter(1, 0)
            return true
        }
        return false
    }

    func encodeGermanJ() -> Bool {
        if stringAt(1, "AH", "UGO") || stringExact("JOHANN") ||
           (stringAt(1, "UNG") && !charAt(4, "L")) {
            metaphAdd("A")
            advanceCounter(1, 0)
            return true
        }
        return false
    }

    func encodeSpanishOjUj() -> Bool {
        if stringAt(1, "OJOBA", "UJUY") {
            if encodeVowels {
                metaphAddStr("HAH", "HAH")
            } else {
                metaphAddStr("HH", "HH")
            }
            advanceCounter(3, 2)
            return true
        }
        return false
    }

    func encodeJToJ() -> Bool {
        if isVowelAt(1) {
            if index == 0 && namesBeginningWithJThatGetAltY() {
                if encodeVowels {
                    metaphAddStr("JA", "A")
                } else {
                    metaphAddAlt("J", "A")
                }
            } else {
                if encodeVowels {
                    metaphAddStr("JA", "JA")
                } else {
                    metaphAdd("J")
                }
            }
            index = skipVowels(index + 1)
            return false
        }
        metaphAdd("J")
        return true
    }

    func encodeSpanishJ2() -> Bool {
        if stringAtStart(-2, "BOJA", "BAJA", "BEJA", "BOJO", "MOJA", "MOJI", "MEJI") ||
           stringAtStart(-3, "FRIJO", "BRUJO", "BRUJA", "GRAJE", "GRIJA", "LEIJA", "QUIJA") ||
           stringAtEnd(-1, "AJOS", "EJOS", "OJAS", "OJOS", "UJON", "AJOZ", "AJAL", "UJAR", "EJON", "EJAN", "AJARA") ||
           (stringAtEnd(-1, "OJA", "EJA") && !stringStart("DEJA")) {
            metaphAdd("H")
            advanceCounter(1, 0)
            return true
        }
        return false
    }

    func encodeJAsVowel() -> Bool {
        if stringAt(0, "JEWSK") {
            metaphAddAlt("J", nil)
            return true
        }

        if (stringAt(1, "L", "T", "K", "S", "N", "M") && !stringAt(2, "A")) ||
           stringStart("FJ", "WOJ", "LJUB", "BJOR", "HAJEK", "HALLELUJA", "LJUBLJANA") ||
           stringAt(0, "JAVIK", "JEVIC") ||
           stringExact("SONJA", "TANJA", "TONJA") {
            return true
        }
        return false
    }

    func namesBeginningWithJThatGetAltY() -> Bool {
        return stringStart("JAN", "JON", "JAN", "JIN", "JEN",
            "JUHL", "JULY", "JOEL", "JOHN", "JOSH", "JUDE", "JUNE", "JONI", "JULI", "JENA",
            "JUNG", "JINA", "JANA", "JENI", "JOEL", "JANN", "JONA", "JENE", "JULE", "JANI", "JONG", "JOHN",
            "JEAN", "JUNG", "JONE", "JARA", "JUST", "JOST", "JAHN", "JACO", "JANG", "JUDE", "JONE",
            "JOANN", "JANEY", "JANAE", "JOANA", "JUTTA", "JULEE", "JANAY", "JANEE", "JETTA",
            "JOHNA", "JOANE", "JAYNA", "JANES", "JONAS", "JONIE", "JUSTA", "JUNIE", "JUNKO", "JENAE",
            "JULIO", "JINNY", "JOHNS", "JACOB", "JETER", "JAFFE", "JESKE", "JANKE", "JAGER", "JANIK",
            "JANDA", "JOSHI", "JULES", "JANTZ", "JEANS", "JUDAH", "JANUS", "JENNY", "JENEE", "JONAH",
            "JONAS", "JACOB", "JOSUE", "JOSEF", "JULES", "JULIE", "JULIA", "JANIE", "JANIS", "JENNA",
            "JANNA", "JEANA", "JENNI", "JEANE", "JONNA", "JAKOB",
            "JORDAN", "JORDON", "JOSEPH", "JOSHUA", "JOSIAH", "JOSPEH", "JUDSON", "JULIAN",
            "JULIUS", "JUNIOR", "JUDITH", "JOESPH", "JOHNIE", "JOANNE", "JEANNE", "JOANNA", "JOSEFA",
            "JULIET", "JANNIE", "JANELL", "JASMIN", "JANINE", "JOHNNY", "JEANIE", "JEANNA", "JOHNNA",
            "JOELLE", "JOVITA", "JOSEPH", "JONNIE", "JANEEN", "JANINA", "JOANIE", "JAZMIN", "JOHNIE",
            "JANENE", "JOHNNY", "JONELL", "JENELL", "JANETT", "JANETH", "JENINE", "JOELLA", "JOEANN",
            "JULIAN", "JOHANA", "JENICE", "JANNET", "JANISE", "JULENE", "JOSHUA", "JANEAN", "JAIMEE",
            "JOETTE", "JANYCE", "JENEVA", "JORDAN", "JACOBS", "JENSEN", "JOSEPH", "JANSEN", "JORDON",
            "JULIAN", "JAEGER", "JACOBY", "JENSON", "JARMAN", "JOSLIN", "JESSEN", "JAHNKE", "JACOBO",
            "JULIEN", "JOSHUA", "JEPSON", "JULIUS", "JANSON", "JACOBI", "JUDSON", "JARBOE", "JOHSON",
            "JANZEN", "JETTON", "JUNKER", "JONSON", "JAROSZ", "JENNER", "JAGGER", "JASMIN", "JEPSEN",
            "JORDEN", "JANNEY", "JUHASZ", "JERGEN",
            "JOHNSON", "JOHNNIE", "JASMINE", "JEANNIE", "JOHANNA", "JANELLE", "JANETTE",
            "JULIANA", "JUSTINA", "JOSETTE", "JOELLEN", "JENELLE", "JULIETA", "JULIANN", "JULISSA",
            "JENETTE", "JANETTA", "JOSELYN", "JONELLE", "JESENIA", "JANESSA", "JAZMINE", "JEANENE",
            "JOANNIE", "JADWIGA", "JOLANDA", "JULIANE", "JANUARY", "JEANICE", "JANELLA", "JEANETT",
            "JENNINE", "JOHANNE", "JOHNSIE", "JANIECE", "JOHNSON", "JENNELL", "JAMISON", "JANSSEN",
            "JOHNSEN", "JARDINE", "JAGGERS", "JURGENS", "JOURDAN", "JULIANO", "JOSEPHS", "JHONSON",
            "JOZWIAK", "JANICKI", "JELINEK", "JANSSON", "JOACHIM", "JANELLE", "JACOBUS", "JENNING",
            "JANTZEN", "JOHNNIE",
            "JOSEFINA", "JEANNINE", "JULIANNE", "JULIANNA", "JONATHAN", "JONATHON", "JEANETTE",
            "JANNETTE", "JEANETTA", "JOHNETTA", "JENNEFER", "JULIENNE", "JOSPHINE", "JEANELLE", "JOHNETTE",
            "JULIEANN", "JOSEFINE", "JULIETTA", "JOHNSTON", "JACOBSON", "JACOBSEN", "JOHANSEN", "JOHANSON",
            "JAWORSKI", "JENNETTE", "JELLISON", "JOHANNES", "JASINSKI", "JUERGENS", "JARNAGIN", "JEREMIAH",
            "JEPPESEN", "JARNIGAN", "JANOUSEK",
            "JOHNATHAN", "JOHNATHON", "JORGENSEN", "JEANMARIE", "JOSEPHINA", "JEANNETTE",
            "JOSEPHINE", "JEANNETTA", "JORGENSON", "JANKOWSKI", "JOHNSTONE", "JABLONSKI", "JOSEPHSON",
            "JOHANNSEN", "JURGENSEN", "JIMMERSON", "JOHANSSON",
            "JAKUBOWSKI")
    }

    // MARK: - K Encoding

    func encodeK() {
        if !encodeSilentK() {
            metaphAdd("K")
            if charAt(1, "K") || charAt(1, "Q") {
                index += 1
            }
        }
    }

    func encodeSilentK() -> Bool {
        if index == 0 && stringStart("KN") {
            if !stringAt(2, "ISH", "ESSET", "IEVEL") {
                return true
            }
        }

        if (stringAt(1, "NOW", "NIT", "NOT", "NOB") && !stringStart("BANKNOTE")) ||
           stringAt(1, "NOCK", "NUCK", "NIFE", "NACK", "NIGHT") {
            if index > 0 && charAt(-1, "N") {
                index += 1
            }
            return true
        }
        return false
    }

    // MARK: - L Encoding

    func encodeL() {
        let saveIdx = index

        interpolateVowelWhenConsLAtEnd()

        if encodeLelyToL() || encodeColonel() || encodeFrenchAult() ||
           encodeFrenchEuil() || encodeFrenchOulx() || encodeSilentLInLm() ||
           encodeSilentLInLkLv() || encodeSilentLInOuld() {
            return
        }

        if encodeLlAsVowelCases() {
            return
        }

        encodeLeCases(saveIdx)
    }

    func interpolateVowelWhenConsLAtEnd() {
        if encodeVowels && stringAtEnd(-1, "DL", "GL", "TL") {
            metaphAdd("A")
        }
    }

    func encodeLelyToL() -> Bool {
        if stringAtEnd(-1, "ILELY") {
            metaphAdd("L")
            index += 2
            return true
        }
        return false
    }

    func encodeColonel() -> Bool {
        if stringAt(-2, "COLONEL") {
            metaphAdd("R")
            index += 1
            return true
        }
        return false
    }

    func encodeFrenchAult() -> Bool {
        if index > 3 &&
           (stringAt(-3, "RAULT", "NAULT", "BAULT", "SAULT", "GAULT", "CAULT") ||
            stringAt(-4, "REAULT", "RIAULT", "NEAULT", "BEAULT")) &&
           !(rootOrInflections("ASSAULT") || stringAt(-8, "SOMERSAULT") || stringAt(-9, "SUMMERSAULT")) {
            index += 1
            return true
        }
        return false
    }

    func encodeFrenchEuil() -> Bool {
        if stringAtEnd(-3, "EUIL") {
            return true
        }
        return false
    }

    func encodeFrenchOulx() -> Bool {
        if stringAtEnd(-2, "OULX") {
            index += 1
            return true
        }
        return false
    }

    func encodeSilentLInLm() -> Bool {
        if stringAt(0, "LM", "LN") {
            if (stringAt(-2, "COLN", "CALM", "BALM", "MALM", "PALM") ||
                stringAtEnd(-1, "OLM") ||
                stringAt(-3, "PSALM", "QUALM") ||
                stringAt(-2, "SALMON", "HOLMES") ||
                stringAt(-1, "ALMOND") ||
                stringAtStart(-1, "ALMS")) &&
               (!stringAt(2, "A") &&
                !stringAt(-2, "BALMO", "PALMER", "PALMOR", "BALMER") &&
                !stringAt(-3, "THALM")) {
                // noop - silent L
            } else {
                metaphAdd("L")
            }
            return true
        }
        return false
    }

    func encodeSilentLInLkLv() -> Bool {
        if (stringAt(-2, "WALK", "YOLK", "FOLK", "HALF", "TALK", "CALF", "BALK", "CALK") ||
            (stringAt(-2, "POLK", "HALV", "SALVE", "CALVE", "SOLDER") &&
             !stringAt(-2, "POLKA", "PALKO", "HALVA", "HALVO", "SALVER", "CALVER")) ||
            (stringAt(-3, "CAULK", "CHALK", "BAULK", "FAULK") && !stringAt(-4, "SCHALK"))) &&
           !stringAt(-5, "GONSALVES", "GONCALVES") &&
           !stringAt(-2, "BALKAN", "TALKAL") &&
           !stringAt(-3, "PAULK", "CHALF") {
            return true
        }
        return false
    }

    func encodeSilentLInOuld() -> Bool {
        if stringAt(-3, "WOULD", "COULD") ||
           (stringAt(-4, "SHOULD") && !stringAt(-4, "SHOULDER")) {
            metaphAddExactApprox("D", "T")
            index += 1
            return true
        }
        return false
    }

    func encodeLlAsVowelSpecialCases() -> Bool {
        if stringAt(-5, "TORTILLA") || stringAt(-8, "RATATOUILLE") ||
           (stringStart("GUILL", "VEILL", "GAILL") &&
            !(stringAt(-3, "GUILLOT", "GUILLOR", "GUILLEN") || stringExact("GUILL"))) ||
           stringStart("ROBILL", "BROUILL", "GREMILL") ||
           (stringAtEnd(-2, "EILLE") && !stringAt(-5, "REVEILLE")) {
            index += 1
            return true
        }
        return false
    }

    func encodeLlAsVowel() -> Bool {
        if stringAtEnd(-1, "ILLO", "ILLA", "ALLE") ||
           (stringEnd("A", "O", "AS", "OS") && stringAt(-1, "AL", "IL") && !stringAt(-1, "ALLA")) ||
           stringStart("LLA", "VILLE", "VILLA", "GALLARDO", "VALLADAR", "MAGALLAN", "CAVALLAR", "BALLASTE") {
            metaphAddAlt("L", nil)
            index += 1
            return true
        }
        return false
    }

    func encodeLlAsVowelCases() -> Bool {
        if charNextIs("L") {
            if encodeLlAsVowelSpecialCases() {
                return true
            } else if encodeLlAsVowel() {
                return true
            }
            index += 1
        }
        return false
    }

    func encodeVowelLeTransposition(_ idx: Int) -> Bool {
        let offset = index - idx
        if encodeVowels && idx > 1 && !isVowelAt(offset - 1) && charAt(offset + 1, "E") &&
           !charAt(offset - 1, "L") && !charAt(offset - 1, "R") &&
           !isVowelAt(offset + 2) &&
           !stringStart("MCCLE", "MCLEL", "EMBLEM", "KADLEC", "ECCLESI", "COMPLEC", "COMPLEJ", "ROBLEDO") &&
           !(idx + 2 == lastIndex && stringAt(offset, "LET")) &&
           !stringAt(offset, "LEG", "LER", "LEX", "LESS", "LESQ", "LECT", "LEDG", "LETE", "LETH", "LETS", "LETT",
                    "LETUS", "LETIV", "LETELY", "LETTER", "LETION", "LETIAN", "LETING", "LETORY", "LETTING") &&
           !(stringAt(offset, "LEMENT") &&
             !(stringAt(-4, "BATTLE", "TANGLE", "PUZZLE", "RABBLE", "BABBLE") || stringAt(-3, "TABLE"))) &&
           !(idx + 2 == lastIndex && stringAt(offset - 2, "OCLES", "ACLES", "AKLES")) &&
           !stringAt(offset - 3, "LISLE", "AISLE") && !stringStart("ISLE") &&
           !stringStart("ROBLES") &&
           !stringAt(offset - 4, "PROBLEM", "RESPLEN") &&
           !stringAt(offset - 3, "REPLEN") &&
           !stringAt(offset - 2, "SPLE") &&
           !charAt(offset - 1, "H") && !charAt(offset - 1, "W") {

            metaphAddStr("AL", "AL")
            flagAlInversion = true

            if charAt(offset + 2, "L") {
                index = idx + 2
            }
            return true
        }
        return false
    }

    func encodeVowelPreserveVowelAfterL(_ idx: Int) -> Bool {
        let offset = idx - index

        if encodeVowels && !isVowelAt(offset - 1) && charAt(offset + 1, "E") && idx > 1 &&
           idx + 1 != lastIndex &&
           !(stringAt(offset + 1, "ES", "ED") && idx + 2 == lastIndex) &&
           !stringAt(offset - 1, "RLEST") {
            metaphAddStr("LA", "LA")
            index = skipVowels(index + 1)
            return true
        }
        return false
    }

    func encodeLeCases(_ idx: Int) {
        if encodeVowelLeTransposition(idx) {
            return
        }
        if encodeVowelPreserveVowelAfterL(idx) {
            return
        }
        metaphAdd("L")
    }

    // MARK: - M Encoding

    func encodeM() {
        if encodeSilentMAtBeginning() || encodeMrAndMrs() ||
           encodeMac() || encodeMpt() {
            return
        }
        encodeMb()
        metaphAdd("M")
    }

    func encodeSilentMAtBeginning() -> Bool {
        return stringAtStart(0, "MN")
    }

    func encodeMrAndMrs() -> Bool {
        if stringExact("MR") {
            if encodeVowels {
                metaphAddStr("MASTAR", "MASTAR")
            } else {
                metaphAddStr("MSTR", "MSTR")
            }
            index += 1
            return true
        } else if stringExact("MRS") {
            if encodeVowels {
                metaphAddStr("MASAS", "MASAS")
            } else {
                metaphAddStr("MSS", "MSS")
            }
            index += 2
            return true
        }
        return false
    }

    func encodeMac() -> Bool {
        if stringAtStart(0, "MC", "MACIVER", "MACEWEN", "MACELROY", "MACILROY", "MACINTOSH") {
            if encodeVowels {
                metaphAddStr("MAK", "MAK")
            } else {
                metaphAddStr("MK", "MK")
            }

            if stringStart("MC") {
                if stringAt(2, "K", "G", "Q") && !stringAt(2, "GEOR") {
                    index += 2
                } else {
                    index += 1
                }
            } else {
                index += 2
            }
            return true
        }
        return false
    }

    func encodeMpt() -> Bool {
        if stringAt(-2, "COMPTROL") || stringAt(-4, "ACCOMPT") {
            metaphAdd("N")
            index += 1
            return true
        }
        return false
    }

    func testSilentMb1() -> Bool {
        return stringAtStart(-3, "THUMB") || stringAtStart(-2, "DUMB", "BOMB", "DAMN", "LAMB", "NUMB", "TOMB")
    }

    func testPronouncedMb() -> Bool {
        return stringAt(-2, "NUMBER") ||
               (stringAt(2, "A", "O") && !stringAt(-2, "DUMBASS")) ||
               stringAt(-2, "LAMBEN", "LAMBER", "LAMBET", "TOMBIG", "LAMBRE")
    }

    func testSilentMb2() -> Bool {
        return charNextIs("B") && index > 1 &&
               (index + 1 == lastIndex ||
                stringAt(2, "ING", "ABL", "LIKE") ||
                stringAtEnd(2, "S") ||
                stringAt(-5, "BUNCOMB") ||
                (stringAtEnd(2, "ED", "ER") &&
                 (stringStart("CLIMB", "PLUMB") || !stringAt(-1, "IMBER", "AMBER", "EMBER", "UMBER")) &&
                 !stringAt(-2, "CUMBER", "SOMBER")))
    }

    func testPronouncedMb2() -> Bool {
        return stringAt(-1, "OMBAS", "OMBAD", "UMBRA") || stringAt(-3, "FLAM")
    }

    func testMn() -> Bool {
        return charNextIs("N") && (index + 1 == lastIndex ||
               stringAtEnd(2, "S", "LY", "ER", "ED", "ING", "EST") ||
               stringAt(-2, "DAMNEDEST") ||
               stringAt(-5, "GODDAMNIT"))
    }

    func encodeMb() {
        if testSilentMb1() {
            if !testPronouncedMb() {
                index += 1
            }
        } else if testSilentMb2() {
            if !testPronouncedMb2() {
                index += 1
            }
        } else if testMn() || charNextIs("M") {
            index += 1
        }
    }

    // MARK: - N Encoding

    func encodeN() {
        if encodeNce() {
            return
        }

        if charNextIs("N") {
            index += 1
        }

        if !stringAt(-2, "MONSIEUR") && !stringAt(-2, "NENESS") {
            metaphAdd("N")
        }
    }

    func encodeNce() -> Bool {
        if stringAt(1, "C", "S") && stringAt(2, "E", "Y", "I") &&
           (index + 2 == lastIndex || (index + 3 == lastIndex && charAt(3, "S"))) {
            metaphAddStr("NTS", "NTS")
            index += 1
            return true
        }
        return false
    }

    // MARK: - P Encoding

    func encodeP() {
        if encodeSilentPAtBeginning() || encodePt() || encodePh() ||
           encodePph() || encodeRps() || encodeCoup() ||
           encodePneum() || encodePsych() || encodePsalm() {
            return
        }
        encodePb()
        metaphAdd("P")
    }

    func encodeSilentPAtBeginning() -> Bool {
        return stringAtStart(0, "PN", "PF", "PS", "PT")
    }

    func encodePt() -> Bool {
        if charNextIs("T") &&
           (stringAtStart(0, "PTERO") || stringAt(-5, "RECEIPT") || stringAt(-4, "ASYMPTOT")) {
            metaphAdd("T")
            index += 1
            return true
        }
        return false
    }

    func encodePh() -> Bool {
        if charNextIs("H") {
            if stringAt(0, "PHTHALEIN") || stringAtStart(0, "PHTH") || stringAt(-3, "APOPHTHEGM") {
                metaphAdd("0")
                index += 3
            } else if index > 0 &&
               (stringAt(2, "AM", "EAD", "OLE", "ELD", "ILL", "OLD", "EAP", "ERD", "ARD", "ANG",
                        "ORN", "EAV", "ART", "OUSE", "AMMER", "AZARD", "UGGER", "OLSTER") &&
                !stringAt(-1, "LPHAM")) &&
               !stringAt(-3, "LYMPH", "NYMPH") {
                metaphAdd("P")
                advanceCounter(2, 1)
            } else {
                metaphAdd("F")
                index += 1
            }
            return true
        }
        return false
    }

    func encodePph() -> Bool {
        if charNextIs("P") && index + 2 < input.count && charAt(2, "H") {
            metaphAdd("F")
            index += 2
            return true
        }
        return false
    }

    func encodeRps() -> Bool {
        if stringAt(-3, "CORPS") && !stringAt(-3, "CORPSE") {
            index += 1
            return true
        }
        return false
    }

    func encodeCoup() -> Bool {
        return stringAtEnd(-3, "COUP") && !stringAt(-5, "RECOUP")
    }

    func encodePneum() -> Bool {
        if stringAt(1, "NEUM") {
            metaphAdd("N")
            index += 1
            return true
        }
        return false
    }

    func encodePsych() -> Bool {
        if stringAt(1, "SYCH") {
            if encodeVowels {
                metaphAddStr("SAK", "SAK")
            } else {
                metaphAddStr("SK", "SK")
            }
            index += 4
            return true
        }
        return false
    }

    func encodePsalm() -> Bool {
        if stringAt(1, "SALM") {
            if encodeVowels {
                metaphAddStr("SAM", "SAM")
            } else {
                metaphAddStr("SM", "SM")
            }
            index += 4
            return true
        }
        return false
    }

    func encodePb() {
        if stringAt(1, "P", "B") {
            index += 1
        }
    }

    // MARK: - Q Encoding

    func encodeQ() {
        if stringAt(0, "QIN") {
            metaphAdd("X")
            return
        }

        if charNextIs("Q") {
            index += 1
        }
        metaphAdd("K")
    }

    // MARK: - R Encoding

    func encodeR() {
        if encodeRz() {
            return
        }

        if !testSilentR() && !encodeVowelReTransposition() {
            metaphAdd("R")
        }

        if charNextIs("R") || stringAt(-6, "POITIERS") {
            index += 1
        }
    }

    func encodeRz() -> Bool {
        if stringAt(-2, "GARZ", "KURZ", "MARZ", "MERZ", "HERZ", "PERZ", "WARZ") ||
           stringAt(0, "RZANO", "RZOLA") || stringAt(-1, "ARZA", "ARZN") {
            return false
        }

        if stringAt(-4, "YASTRZEMSKI") {
            metaphAddAlt("R", "X")
            index += 1
            return true
        }

        if stringAt(-1, "BRZEZINSKI") {
            metaphAddStr("RS", "RJ")
            index += 3
            return true
        }

        if stringAt(-1, "TRZ", "PRZ", "KRZ") ||
           (stringAt(0, "RZ") && (isVowelAt(-1) || index == 0)) {
            metaphAddStr("RS", "X")
            index += 1
            return true
        }

        if stringAt(-1, "BRZ", "DRZ", "GRZ") {
            metaphAddStr("RS", "J")
            index += 1
            return true
        }

        return false
    }

    func testSilentR() -> Bool {
        if (index == lastIndex &&
            stringAt(-2, "IER") &&
            (stringAt(-5, "MET", "VIV", "LUC") ||
             stringAt(-6, "CART", "DOSS", "FOUR", "OLIV", "BUST", "DAUM", "ATEL", "SONN",
                     "CORM", "MERC", "PELT", "POIR", "BERN", "FORT", "GREN", "SAUC", "GAGN", "GAUT", "GRAN",
                     "FORC", "MESS", "LUSS", "MEUN", "POTH", "HOLL", "CHEN") ||
             stringAt(-7, "CROUP", "TORCH", "CLOUT", "FOURN", "GAUTH", "TROTT", "DEROS", "CHART") ||
             stringAt(-8, "CHEVAL", "LAVOIS", "PELLET", "SOMMEL", "TREPAN", "LETELL", "COLOMB") ||
             stringAt(-9, "CHARCUT") || stringAt(-10, "CHARPENT"))) ||
           stringAt(-2, "SURBURB", "WORSTED", "WORCESTER") ||
           stringAt(-7, "MONSIEUR") || stringAt(-6, "POITIERS") {
            return true
        }
        return false
    }

    func encodeVowelReTransposition() -> Bool {
        if encodeVowels && charNextIs("E") && input.count > 3 &&
           !stringStart("OUTRE", "LIBRE", "ANDRE") && !stringExact("FRED", "TRES") &&
           !stringAt(-2, "LDRED", "LFRED", "NDRED", "NFRED", "NDRES", "IFRED") &&
           !isVowelAt(-1) &&
           (index + 1 == lastIndex || stringAtEnd(2, "D", "S")) {
            metaphAddStr("AR", "AR")
            return true
        }
        return false
    }
}
