// MARK: - Consonant Encoders

extension Metaphone3Encoder {

    // MARK: - B Encoding

    func encodeB() {
        if encodeSilentB() {
            return
        }

        // "-mb", e.g. "dumb", already skipped over under 'M'
        metaphAddExactApprox("B", "P")

        // Skip double B, or BPx where X isn't H
        if charNextIs("B") || (charNextIs("P") && index + 2 < input.count && input[index + 2] != "H") {
            index += 1
        }
    }

    func encodeSilentB() -> Bool {
        // 'debt', 'doubt', 'subtle'
        if stringAt(-2, "DEBT", "SUBTL", "SUBTIL") || stringAt(-3, "DOUBT") {
            metaphAdd("T")
            index += 1
            return true
        }
        return false
    }

    // MARK: - C Encoding

    func encodeC() {
        if encodeSilentCAtBeginning() ||
           encodeCaToS() ||
           encodeCoToS() ||
           encodeCh() ||
           encodeCcia() ||
           encodeCc() ||
           encodeCkCgCq() ||
           encodeCFrontVowel() ||
           encodeSilentC() ||
           encodeCz() ||
           encodeCs() {
            return
        }

        if !stringAt(-1, "C", "K", "G", "Q") {
            metaphAdd("K")
        }

        // Name sent in 'mac caffrey', 'mac gregor'
        if stringAt(1, " C", " Q", " G") {
            index += 1
        } else {
            if stringAt(1, "C", "K", "Q") && !stringAt(1, "CE", "CI") {
                index += 1
                if stringAt(1, "C", "K", "Q") && !stringAt(2, "CE", "CI") {
                    index += 1
                }
            }
        }
    }

    func encodeSilentCAtBeginning() -> Bool {
        if index == 0 && stringAt(0, "CT", "CN") {
            return true
        }
        return false
    }

    func encodeCaToS() -> Bool {
        // Special case: 'caesar', and where cedilla not used
        if (index == 0 && stringAt(0, "CAES", "CAEC", "CAEM")) ||
           stringStart("FACADE", "FRANCAIS", "FRANCAIX", "LINGUICA", "GONCALVES", "PROVENCAL") {
            metaphAdd("S")
            advanceCounter(1, 0)
            return true
        }
        return false
    }

    func encodeCoToS() -> Bool {
        // e.g. 'coelacanth'
        if stringAt(0, "COEL") && (isVowelAt(4) || index + 3 == lastIndex) ||
           stringAt(0, "COENA", "COENO") ||
           stringStart("GARCON", "FRANCOIS", "MELANCON") {
            metaphAdd("S")
            advanceCounter(2, 0)
            return true
        }
        return false
    }

    func encodeCh() -> Bool {
        guard stringAt(0, "CH") else { return false }

        if encodeChae() || encodeChToH() || encodeSilentCh() || encodeArch() ||
           encodeChToX() || encodeEnglishChToK() || encodeGermanicChToK() ||
           encodeGreekChInitial() || encodeGreekChNonInitial() {
            return true
        }

        if index > 0 {
            if stringStart("MC") && index == 1 {
                metaphAdd("K")
            } else {
                metaphAddAlt("X", "K")
            }
        } else {
            metaphAdd("X")
        }

        index += 1
        return true
    }

    func encodeChae() -> Bool {
        if index > 0 && stringAt(2, "AE") {
            if stringStart("RACHAEL") {
                metaphAdd("X")
            } else if !stringAt(-1, "C", "K", "G", "Q") {
                metaphAdd("K")
            }
            advanceCounter(3, 1)
            return true
        }
        return false
    }

    func encodeChToH() -> Bool {
        // Hebrew => 'H', e.g. 'channukah', 'chabad'
        if (index == 0 && stringAt(2, "AIM", "ETH", "ELM", "ASID", "AZAN",
            "UPPAH", "UTZPA", "ALLAH", "ALUTZ", "AMETZ",
            "ESHVAN", "ADARIM", "ANUKAH", "ALLLOTH", "ANNUKAH", "AROSETH")) ||
           stringAt(-3, "CLACHAN") {
            metaphAdd("H")
            advanceCounter(2, 1)
            return true
        }
        return false
    }

    func encodeSilentCh() -> Bool {
        if stringAt(-2, "YACHT", "FUCHSIA") ||
           stringStart("STRACHAN", "CRICHTON") ||
           (stringAt(-3, "DRACHM") && !stringAt(-3, "DRACHMA")) {
            index += 1
            return true
        }
        return false
    }

    func encodeChToX() -> Bool {
        if (stringAt(-2, "OACH", "EACH", "EECH", "OUCH", "OOCH", "MUCH", "SUCH") && !stringAt(-3, "JOACH")) ||
           stringAtEnd(-1, "ACHA", "ACHO") ||
           stringAtEnd(0, "CHOT", "CHOD", "CHAT") ||
           (stringAtEnd(-1, "OCHE") && !stringAt(-2, "DOCHE")) ||
           stringAt(-4, "ATTACH", "DETACH", "KOVACH", "PARACHUT") ||
           stringAt(-5, "SPINACH", "MASSACHU") ||
           stringStart("MACHAU") ||
           (stringAt(-3, "THACH") && !stringAt(2, "E")) ||
           stringAt(-2, "VACHON") {
            metaphAdd("X")
            index += 1
            return true
        }
        return false
    }

    func encodeEnglishChToK() -> Bool {
        if (index == 1 && rootOrInflections("ACHE")) ||
           ((index > 3 && rootOrInflections(from: index - 1, "ACHE")) &&
            stringStart("EAR", "HEAD", "BACK", "HEART", "BELLY", "TOOTH")) ||
           stringAt(-1, "ECHO") ||
           stringAt(-2, "MICHEAL") ||
           stringAt(-4, "JERICHO") ||
           stringAt(-5, "LEPRECH") {
            metaphAddAlt("K", "X")
            index += 1
            return true
        }
        return false
    }

    func encodeGermanicChToK() -> Bool {
        if (index > 1 &&
            !isVowelAt(-2) &&
            stringAt(-1, "ACH") &&
            !stringAt(-2, "MACHADO", "MACHUCA", "LACHANC", "LACHAPE", "KACHATU") &&
            !stringAt(-3, "KHACHAT") &&
            (!charAt(2, "I") && (!charAt(2, "E") || stringAt(-2, "BACHER", "MACHER", "MACHEN", "LACHER"))) ||
            (stringAt(2, "T", "S") && !(stringStart("LUNCHTIME", "WHICHSOEVER"))) ||
            stringStart("SCHR") ||
            (index > 2 && stringAt(-2, "MACHE")) ||
            (index == 2 && stringAt(-2, "ZACH")) ||
            stringAt(-4, "SCHACH") ||
            stringAt(-1, "ACHEN") ||
            stringAt(-3, "SPICH", "ZURCH", "BUECH") ||
            (stringAt(-3, "KIRCH", "JOACH", "BLECH", "MALCH") &&
             !(stringAt(-3, "KIRCHNER") || index + 1 == lastIndex)) ||
            stringAtEnd(-2, "NICH", "LICH", "BACH") ||
            (stringAtEnd(-3, "URICH", "BRICH", "ERICH", "DRICH", "NRICH") &&
             !stringAtEnd(-5, "ALDRICH") &&
             !stringAtEnd(-6, "GOODRICH") &&
             !stringAtEnd(-7, "GINGERICH"))) ||
           stringAtEnd(-4, "ULRICH", "LFRICH", "LLRICH", "EMRICH", "ZURICH", "EYRICH") ||
           ((stringAt(-1, "A", "O", "U", "E") || index == 0) &&
            stringAt(2, "L", "R", "N", "M", "B", "H", "F", "V", "W", " ")) {

            if stringAt(2, "R", "L") || isSlavoGermanic() {
                metaphAdd("K")
            } else {
                metaphAddAlt("K", "X")
            }
            index += 1
            return true
        }
        return false
    }

    func encodeArch() -> Bool {
        if stringAt(-2, "ARCH") {
            if ((isVowelAt(2) && stringAt(-2, "ARCHA", "ARCHI", "ARCHO", "ARCHU", "ARCHY")) ||
                stringAt(-2, "ARCHEA", "ARCHEG", "ARCHEO", "ARCHET", "ARCHEL", "ARCHES", "ARCHEP", "ARCHEM", "ARCHEN") ||
                stringAtEnd(-2, "ARCH") ||
                stringStart("MENARCH")) &&
               (!rootOrInflections("ARCH") &&
                !stringAt(-4, "SEARCH", "POARCH") &&
                !stringStart("ARCHER", "ARCHIE", "ARCHENEMY", "ARCHIBALD", "ARCHULETA", "ARCHAMBAU") &&
                !((((stringAt(-3, "LARCH", "MARCH", "PARCH") ||
                    stringAt(-4, "STARCH")) &&
                   !stringStart("EPARCH", "NOMARCH", "EXILARCH", "HIPPARCH", "MARCHESE", "ARISTARCH", "MARCHETTI")) ||
                   rootOrInflections("STARCH")) &&
                  (!stringAt(-2, "ARCHU", "ARCHY") || stringStart("STARCHY")))) {
                metaphAddAlt("K", "X")
            } else {
                metaphAdd("X")
            }
            index += 1
            return true
        }
        return false
    }

    func encodeGreekChInitial() -> Bool {
        if (stringAt(0, "CHAMOM", "CHARAC", "CHARIS", "CHARTO", "CHARTU", "CHARYB", "CHRIST", "CHEMIC", "CHILIA") ||
            (stringAt(0, "CHEMI", "CHEMO", "CHEMU", "CHEMY", "CHOND", "CHONA", "CHONI", "CHOIR", "CHASM",
                     "CHARO", "CHROM", "CHROI", "CHAMA", "CHALC", "CHALD", "CHAET", "CHIRO", "CHILO", "CHELA", "CHOUS",
                     "CHEIL", "CHEIR", "CHEIM", "CHITI", "CHEOP") &&
             !(stringAt(0, "CHEMIN") || stringAt(-2, "ANCHONDO"))) ||
            (stringAt(0, "CHISM", "CHELI") &&
             !(stringStart("MICHEL", "MACHISMO", "RICHELIEU", "REVANCHISM") || stringExact("CHISM"))) ||
            (stringAt(0, "CHOR", "CHOL", "CHYM", "CHYL", "CHLO", "CHOS", "CHUS", "CHOE") &&
             !stringStart("CHOLLO", "CHOLLA", "CHORIZ")) ||
            (stringAt(0, "CHAO") && index + 3 != lastIndex) ||
            (stringAt(0, "CHIA") && !(stringStart("CHIAPAS", "APPALACHIA"))) ||
            stringAt(0, "CHIMERA", "CHIMAER", "CHIMERI") ||
            stringStart("CHAME", "CHELO", "CHITO") ||
            ((index + 4 == lastIndex || index + 5 == lastIndex) && stringAt(-1, "OCHETE"))) &&
           !(stringExact("CHORE", "CHOLO", "CHOLA") ||
             stringAt(0, "CHORT", "CHOSE") ||
             stringAt(-3, "CROCHET") ||
             stringStart("CHEMISE", "CHARISE", "CHARISS", "CHAROLE")) {

            if stringAt(2, "R", "L") {
                metaphAdd("K")
            } else {
                metaphAddAlt("K", "X")
            }
            index += 1
            return true
        }
        return false
    }

    func encodeGreekChNonInitial() -> Bool {
        if stringAt(-2, "LYCHN", "TACHO", "ORCHO", "ORCHI", "LICHO", "ORCHID", "NICHOL",
                   "MECHAN", "LICHEN", "MACHIC", "PACHEL", "RACHIF", "RACHID",
                   "RACHIS", "RACHIC", "MICHAL", "ORCHESTR") ||
           stringAt(-3, "MELCH", "GLOCH", "TRACH", "TROCH", "BRACH", "SYNCH", "PSYCH", "STICH", "PULCH", "EPOCH") ||
           (stringAt(-3, "TRICH") && !stringAt(-5, "OSTRICH")) ||
           (stringAt(-2, "TYCH", "TOCH", "BUCH", "MOCH", "CICH", "DICH", "NUCH", "EICH", "LOCH",
                    "DOCH", "ZECH", "WYCH") && !(stringAt(-4, "INDOCHINA") || stringAt(-2, "BUCHON"))) ||
           ((index == 1 || index == 2) && stringAt(-1, "OCHER", "ECHIN", "ECHID")) ||
           stringAt(-4, "BRONCH", "STOICH", "STRYCH", "TELECH", "PLANCH", "CATECH", "MANICH", "MALACH",
                   "BIANCH", "DIDACH", "BRANCHIO", "BRANCHIF") ||
           stringStart("ICHA", "ICHN") ||
           (stringAt(-1, "ACHAB", "ACHAD", "ACHAN", "ACHAZ") && !stringAt(-2, "MACHADO", "LACHANC")) ||
           stringAt(-1, "ACHISH", "ACHILL", "ACHAIA", "ACHENE", "ACHAIAN", "ACHATES", "ACHIRAL", "ACHERON",
                   "ACHILLEA", "ACHIMAAS", "ACHILARY", "ACHELOUS", "ACHENIAL", "ACHERNAR",
                   "ACHALASIA", "ACHILLEAN", "ACHIMENES", "ACHIMELECH", "ACHITOPHEL") ||
           (index == 2 && stringStart("INCHOA")) ||
           stringStart("ISCH") ||
           (index + 1 == lastIndex && stringAt(-1, "A", "O", "U", "E") &&
            !(stringStart("DEBAUCH") || stringAt(-2, "MUCH", "SUCH", "KOCH") || stringAt(-5, "OODRICH", "ALDRICH"))) {

            metaphAddAlt("K", "X")
            index += 1
            return true
        }
        return false
    }

    func encodeCcia() -> Bool {
        // e.g., 'focaccia'
        if stringAt(1, "CIA") {
            metaphAddAlt("X", "S")
            index += 1
            return true
        }
        return false
    }

    func encodeCc() -> Bool {
        // Double 'C', but not if e.g. 'McClellan'
        if stringAt(0, "CC") && !(index == 1 && input[0] == "M") {
            if stringAt(-3, "FLACCID") {
                metaphAdd("S")
                advanceCounter(2, 1)
                return true
            }

            // 'bacci', 'bertucci', other italian
            if stringAtEnd(2, "I") || stringAt(2, "IO") || stringAtEnd(2, "INO", "INI") {
                metaphAdd("X")
                advanceCounter(2, 1)
                return true
            }

            // 'accident', 'accede', 'succeed'
            if stringAt(2, "I", "E", "Y") && !(charAt(2, "H") || stringAt(-2, "SOCCER")) {
                metaphAddStr("KS", "KS")
                advanceCounter(2, 1)
                return true
            }

            metaphAdd("K")
            index += 1
            return true
        }
        return false
    }

    func encodeCkCgCq() -> Bool {
        if stringAt(0, "CK", "CG", "CQ") {
            // Eastern European spelling e.g. 'gorecki' == 'goresky'
            if stringAtEnd(0, "CKI", "CKY") && input.count > 6 {
                metaphAddStr("K", "SK")
            } else {
                metaphAdd("K")
            }
            index += 1
            if stringAt(1, "K", "G", "Q") {
                index += 1
            }
            return true
        }
        return false
    }

    func encodeCFrontVowel() -> Bool {
        if stringAt(0, "CI", "CE", "CY") {
            if encodeBritishSilentCE() || encodeCe() || encodeCi() || encodeLatinateSuffixes() {
                advanceCounter(1, 0)
                return true
            }
            metaphAdd("S")
            advanceCounter(1, 0)
            return true
        }
        return false
    }

    func encodeBritishSilentCE() -> Bool {
        // English place names like 'gloucester'
        if stringAtEnd(1, "ESTER") || stringAt(1, "ESTERSHIRE") {
            return true
        }
        return false
    }

    func encodeCe() -> Bool {
        if (stringAt(1, "EAN") && isVowelAt(-1)) ||
           (stringAtEnd(-1, "ACEA") && !stringStart("PANACEA")) ||
           stringAt(1, "ELLI", "ERTO", "EORL") ||
           stringAtEnd(-3, "CROCE") ||
           stringAt(-3, "DOLCE") ||
           stringAtEnd(1, "ELLO") {
            metaphAddAlt("X", "S")
            return true
        }
        return false
    }

    func encodeCi() -> Bool {
        if (stringAtEnd(1, "INI") && !stringExact("MANCINI")) ||
           stringAtEnd(-1, "ICI") ||
           stringAt(-1, "RCIAL", "NCIAL", "RCIAN", "UCIUS") ||
           stringAt(-3, "MARCIA") ||
           stringAt(-2, "ANCIENT") {
            metaphAddAlt("X", "S")
            return true
        }

        if stringAt(-4, "COERCION") {
            metaphAdd("J")
            return true
        }

        if (stringAt(0, "CIO", "CIE", "CIA") && isVowelAt(-1)) || stringAt(1, "IAO") {
            if (stringAt(0, "CIAN", "CIAL", "CIAO", "CIES", "CIOL", "CION") ||
                stringAt(-3, "GLACIER") ||
                stringAt(0, "CIENT", "CIENC", "CIOUS", "CIATE", "CIATI", "CIATO", "CIABL", "CIARY") ||
                stringAtEnd(0, "CIA", "CIO", "CIAS", "CIOS")) &&
               !(stringAt(-4, "ASSOCIATION") || stringStart("OCIE") ||
                 stringAt(-2, "LUCIO", "SOCIO", "SOCIE", "MACIAS", "LUCIANO", "HACIENDA") ||
                 stringAt(-3, "GRACIE", "GRACIA", "MARCIANO") ||
                 stringAt(-4, "PALACIO", "POLICIES", "FELICIANO") ||
                 stringAt(-5, "MAURICIO") ||
                 stringAt(-6, "ANDALUCIA") ||
                 stringAt(-7, "ENCARNACION")) {
                metaphAddAlt("X", "S")
            } else {
                metaphAddAlt("S", "X")
            }
            return true
        }
        return false
    }

    func encodeLatinateSuffixes() -> Bool {
        if stringAt(1, "EOUS", "IOUS") {
            metaphAddAlt("X", "S")
            return true
        }
        return false
    }

    func encodeSilentC() -> Bool {
        if stringAt(1, "T", "S") && stringStart("INDICT", "TUCSON", "CONNECTICUT") {
            return true
        }
        return false
    }

    func encodeCz() -> Bool {
        if stringAt(1, "Z") && !stringAt(-1, "ECZEMA") {
            if stringAt(0, "CZAR") {
                metaphAdd("S")
            } else {
                metaphAdd("X")
            }
            index += 1
            return true
        }
        return false
    }

    func encodeCs() -> Bool {
        if stringStart("KOVACS") {
            metaphAddStr("KS", "X")
            index += 1
            return true
        }

        if stringAtEnd(-1, "ACS") && !stringAt(-4, "ISAACS") {
            metaphAdd("X")
            index += 1
            return true
        }
        return false
    }

    // MARK: - D Encoding

    func encodeD() {
        if encodeDg() || encodeDj() || encodeDtDd() ||
           encodeDToJ() || encodeDous() || encodeSilentD() {
            return
        }

        if encodeExact {
            if stringAtEnd(-3, "SSED") {
                metaphAdd("T")
            } else {
                metaphAdd("D")
            }
        } else {
            metaphAdd("T")
        }
    }

    func encodeDg() -> Bool {
        if stringAt(0, "DG") {
            if stringAt(2, "A", "O") ||
               stringAt(1, "GUN", "GUT", "GEAR", "GLAS", "GRIP", "GREN", "GILL", "GRAF",
                       "GUARD", "GUILT", "GRAVE", "GRASS", "GROUSE") {
                metaphAddExactApprox("DG", "TK")
            } else {
                metaphAdd("J")
            }
            index += 1
            return true
        }
        return false
    }

    func encodeDj() -> Bool {
        if stringAt(0, "DJ") {
            metaphAdd("J")
            index += 1
            return true
        }
        return false
    }

    func encodeDtDd() -> Bool {
        if stringAt(0, "DT", "DD") {
            if stringAt(0, "DTH") {
                metaphAddExactApprox("D0", "T0")
                index += 2
            } else {
                if encodeExact {
                    if stringAt(0, "DT") {
                        metaphAdd("T")
                    } else {
                        metaphAdd("D")
                    }
                } else {
                    metaphAdd("T")
                }
                index += 1
            }
            return true
        }
        return false
    }

    func encodeDToJ() -> Bool {
        if (stringAt(0, "DUL") && isVowelAt(-1) && isVowelAt(3)) ||
           stringAtEnd(-1, "LDIER", "NDEUR", "EDURE", "RDURE") ||
           stringAt(-3, "CORDIAL") ||
           stringAt(-1, "ADUA", "IDUA", "IDUU", "NDULA", "NDULU", "EDUCA") {
            metaphAddExactApproxAlt("J", "D", "J", "T")
            advanceCounter(1, 0)
            return true
        }
        return false
    }

    func encodeDous() -> Bool {
        if stringAt(1, "UOUS") {
            metaphAddExactApproxAlt("J", "D", "J", "T")
            advanceCounter(3, 0)
            return true
        }
        return false
    }

    func encodeSilentD() -> Bool {
        return stringAt(-2, "WEDNESDAY") ||
               stringAt(-3, "HANDKER", "HANDSOM", "WINDSOR") ||
               stringEnd("PERNOD", "ARTAUD", "RENAUD", "RIMBAUD", "MICHAUD", "BICHAUD")
    }

    // MARK: - F Encoding

    func encodeF() {
        // Encode cases where "-FT-" => "T" is usually silent
        if stringAt(-1, "OFTEN") {
            metaphAddStr("F", "FT")
            index += 1
            return
        }

        if charNextIs("F") {
            index += 1
        }
        metaphAdd("F")
    }

    // MARK: - G Encoding

    func encodeG() {
        if encodeSilentGAtBeginning() || encodeGg() || encodeGk() || encodeGh() ||
           encodeSilentG() || encodeGn() || encodeGl() || encodeInitialGFrontVowel() ||
           encodeNger() || encodeGer() || encodeGel() || encodeNonInitialGFrontVowel() ||
           encodeGaToJ() {
            return
        }

        if !stringAt(-1, "C", "K", "G", "Q") {
            metaphAddExactApprox("G", "K")
        }
    }

    func encodeSilentGAtBeginning() -> Bool {
        return stringAtStart(0, "GN")
    }

    func encodeGg() -> Bool {
        if charNextIs("G") {
            if stringAt(-1, "AGGIA", "OGGIA", "AGGIO", "EGGIO", "EGGIA", "IGGIO") ||
               (stringAt(-1, "UGGIE") && !(index + 3 == lastIndex || index + 4 == lastIndex)) ||
               stringAtEnd(-1, "AGGI", "OGGI") ||
               stringAt(-2, "SUGGES", "XAGGER", "REGGIE") {
                if stringAt(-2, "SUGGEST") {
                    metaphAddExactApprox("G", "K")
                }
                metaphAdd("J")
                advanceCounter(2, 1)
            } else {
                metaphAddExactApprox("G", "K")
                index += 1
            }
            return true
        }
        return false
    }

    func encodeGk() -> Bool {
        if charNextIs("K") {
            metaphAdd("K")
            index += 1
            return true
        }
        return false
    }

    func encodeGh() -> Bool {
        if charNextIs("H") {
            if encodeGhAfterConsonant() || encodeInitialGh() || encodeGhToJ() ||
               encodeGhToH() || encodeUght() || encodeGhHPartOfOtherWord() ||
               encodeSilentGh() || encodeGhToF() {
                return true
            }
            metaphAddExactApprox("G", "K")
            index += 1
            return true
        }
        return false
    }

    func encodeGhAfterConsonant() -> Bool {
        if index > 0 && !isVowelAt(-1) && !stringAtEnd(-3, "HALGH") {
            metaphAddExactApprox("G", "K")
            index += 1
            return true
        }
        return false
    }

    func encodeInitialGh() -> Bool {
        if index == 0 {
            if charAt(2, "I") {
                metaphAdd("J")
            } else {
                metaphAddExactApprox("G", "K")
            }
            index += 1
            return true
        }
        return false
    }

    func encodeGhToJ() -> Bool {
        if stringAtEnd(-2, "ALGH") {
            metaphAddAlt("J", nil)
            index += 1
            return true
        }
        return false
    }

    func encodeGhToH() -> Bool {
        if (stringAt(-4, "DONO", "DONA") && isVowelAt(2)) || stringAt(-5, "CALLAGHAN") {
            metaphAdd("H")
            index += 1
            return true
        }
        return false
    }

    func encodeUght() -> Bool {
        if stringAt(-1, "UGHT") {
            if (stringAt(-3, "LAUGH") && !(stringAt(-4, "SLAUGHT") || stringAt(-3, "LAUGHTO"))) ||
               stringAt(-4, "DRAUGH") {
                metaphAddStr("FT", "FT")
            } else {
                metaphAdd("T")
            }
            index += 2
            return true
        }
        return false
    }

    func encodeGhHPartOfOtherWord() -> Bool {
        if stringAt(1, "HOUS", "HEAD", "HOLE", "HORN", "HARN") {
            metaphAddExactApprox("G", "K")
            index += 1
            return true
        }
        return false
    }

    func encodeSilentGh() -> Bool {
        if ((stringAt(-2, "B", "H", "D", "G", "L") ||
             (stringAt(-3, "B", "H", "D", "K", "W", "N", "P", "V") && !stringStart("ENOUGH")) ||
             stringAt(-4, "B", "H", "PL", "SL") ||
             (index > 0 && (charAt(-1, "I") || stringStart("PUGH") ||
              stringAtEnd(-1, "AGH") || stringAt(-4, "GERAGH", "DRAUGH") ||
              (stringAt(-3, "GAUGH", "GEOGH", "MAUGH") && !stringStart("MCGAUGHEY")) ||
              (stringAt(-2, "OUGH") && index > 3 && !stringAt(-4, "CCOUGH", "ENOUGH", "TROUGH", "CLOUGH"))))) &&
            (stringAt(-3, "VAUGH", "FEIGH", "LEIGH") ||
             stringAt(-2, "HIGH", "TIGH") ||
             index + 1 == lastIndex ||
             (stringAtEnd(2, "IE", "EY", "ES", "ER", "ED", "TY") && !stringAt(-5, "GALLAGHER")) ||
             stringAtEnd(2, "Y", "ING", "OUT", "ERTY") ||
             (!isVowelAt(2) || stringAt(-3, "GAUGH", "GEOGH", "MAUGH") || stringAt(-4, "BROUGHAM")))) &&
           !(stringStart("BALOGH", "SABAGH") || stringAt(-2, "BAGHDAD") ||
             stringAt(-3, "WHIGH") || stringAt(-5, "SABBAGH", "AKHLAGH")) {
            index += 1
            return true
        }
        return false
    }

    func encodeGhSpecialCases() -> Bool {
        var handled = false

        if stringAt(-6, "HICCOUGH") {
            metaphAdd("P")
            handled = true
        } else if stringStart("LOUGH") {
            metaphAdd("K")
            handled = true
        } else if stringStart("BALOGH") {
            metaphAddExactApproxAlt("G", "", "K", "")
            handled = true
        } else if stringAt(-3, "LAUGHLIN", "COUGHLAN", "LOUGHLIN") {
            metaphAddAlt("K", "F")
            handled = true
        } else if stringAt(-3, "GOUGH") || stringAt(-7, "COLCLOUGH") {
            metaphAddAlt(nil, "F")
            handled = true
        }

        if handled {
            index += 1
        }
        return handled
    }

    func encodeGhToF() -> Bool {
        if encodeGhSpecialCases() {
            return true
        }

        if index > 2 && charAt(-1, "U") && isVowelAt(-2) &&
           stringAt(-3, "C", "G", "L", "R", "T", "N", "S") &&
           !stringAt(-4, "BREUGHEL", "FLAUGHER") {
            metaphAdd("F")
            index += 1
            return true
        }
        return false
    }

    func encodeSilentG() -> Bool {
        if stringAtEnd(-1, "EGM", "IGM", "AGM") || stringAtEnd(0, "GT") || stringExact("HUGES") {
            return true
        }
        if stringStart("NG") && index != lastIndex {
            return true
        }
        return false
    }

    func encodeGn() -> Bool {
        if charNextIs("N") {
            if (index > 1 &&
                ((stringAt(-1, "I", "U", "E") ||
                  stringAt(-3, "CHAGNON", "LORGNETTE") ||
                  stringAt(-2, "COGNAC", "LAGNIAPPE") ||
                  stringAt(-4, "BOLOGN") ||
                  stringAt(-5, "COMPAGNIE")) &&
                 !(stringAt(2, "ATE", "ITY", "ATOR", "ATION") ||
                   (stringAt(2, "AN", "AC", "IA", "UM") && !(stringAt(-3, "POIGNANT") || stringAt(-2, "COGNAC"))) ||
                   stringStart("SPIGNER", "STEGNER") ||
                   stringExact("SIGNE") ||
                   stringAt(-2, "LIGNI", "LIGNO", "REGNA", "DIGNI", "WEGNE", "TIGNE",
                           "RIGNE", "REGNE", "TIGNO", "SIGNAL", "SIGNIF", "SIGNAT") ||
                   stringAt(-1, "IGNIT")) &&
                 !stringAt(-2, "SIGNET", "LIGNEO"))) ||
               (stringAtEnd(0, "GNE", "GNA") && !stringAt(-2, "SIGNA", "MAGNA", "SIGNE")) {
                metaphAddExactApproxAlt("N", "GN", "N", "KN")
            } else {
                metaphAddExactApprox("GN", "KN")
            }
            index += 1
            return true
        }
        return false
    }

    func encodeGl() -> Bool {
        if stringAt(1, "LIA", "LIO", "LIE") && isVowelAt(-1) {
            metaphAddExactApproxAlt("L", "GL", "L", "KL")
            index += 1
            return true
        }
        return false
    }

    func encodeInitialGFrontVowel() -> Bool {
        if index == 0 && frontVowel(1) {
            if stringExact("GILA") {
                metaphAdd("H")
            } else if initialGSoft() {
                metaphAddExactApproxAlt("J", "G", "J", "K")
            } else if charNextIs("E") || charNextIs("I") {
                metaphAddExactApproxAlt("G", "J", "K", "J")
            } else {
                metaphAddExactApprox("G", "K")
            }
            advanceCounter(1, 0)
            return true
        }
        return false
    }

    func initialGSoft() -> Bool {
        if (stringAt(1, "EL", "EM", "EN", "EO", "ER", "ES", "IA", "IN", "IO", "IP", "IU", "YM", "YN",
                    "YP", "YR", "EE", "IRA", "IRO") &&
            !stringAt(1, "ELD", "ELT", "ERT", "INZ", "ERH", "ITE", "ERD", "ERL", "ERN", "INT",
                     "EES", "EEK", "ELB", "EER", "ERSH", "ERST", "INSB", "INGR", "EROW", "ERKE", "EREN",
                     "ELLER", "ERDIE", "ERBER", "ESUND", "ESNER", "INGKO", "INKGO",
                     "IPPER", "ESELL", "IPSON", "EEZER", "ERSON", "ELMAN",
                     "ESTALT", "ESTAPO", "INGHAM", "ERRITY", "ERRISH", "ESSNER", "ENGLER",
                     "YNAECOL", "YNECOLO", "ENTHNER", "ERAGHTY",
                     "INGERICH", "EOGHEGAN")) ||
           (isVowelAt(1) &&
            (stringAt(1, "EE ", "EEW") ||
             (stringAt(1, "IGI", "IRA", "IBE", "AOL", "IDE", "IGL") && !stringAt(1, "IDEON")) ||
             stringAt(1, "ILES", "INGI", "ISEL", "IBBER", "IBBET", "IBLET", "IBRAN", "IGOLO", "IRARD", "IGANT",
                     "IRAFFE", "EEWHIZ", "ILLETTE", "IBRALTA") ||
             (stringAt(1, "INGER") && !stringAt(1, "INGERICH")))) {
            return true
        }
        return false
    }

    func encodeNger() -> Bool {
        if stringAt(-1, "NGER") {
            if !(rootOrInflections("ANGER") || rootOrInflections("LINGER") ||
                 rootOrInflections("MALINGER") || rootOrInflections("FINGER") ||
                 (stringAt(-3, "HUNG", "FING", "BUNG", "WING", "RING", "DING", "ZENG", "ZING",
                          "JUNG", "LONG", "PING", "CONG", "MONG", "BANG", "GANG", "HANG", "LANG", "SANG", "SING",
                          "WANG", "ZANG") &&
                  !(stringAt(-6, "BOULANG", "SLESING", "KISSING", "DERRING", "BARRING", "PHALANGER") ||
                    stringAt(-8, "SCHLESING") ||
                    stringAt(-5, "SALING", "BELANG") ||
                    stringAt(-4, "CHANG"))) ||
                 stringAt(-4, "STING", "YOUNG") || stringAt(-5, "STRONG") ||
                 stringStart("UNG", "ENG", "ING", "SENGER") ||
                 stringAt(0, "GERICH") ||
                 stringAt(-2, "ANGERLY", "ANGERBO", "INGERSO") ||
                 stringAt(-3, "WENGER", "MUNGER", "SONGER", "KINGER", "LINGERF") ||
                 stringAt(-4, "FLINGER", "SLINGER", "STANGER", "STENGER", "KLINGER", "CLINGER") ||
                 stringAt(-5, "SPRINGER", "SPRENGER")) {
                metaphAddExactApproxAlt("J", "G", "J", "K")
            } else {
                metaphAddExactApproxAlt("G", "J", "K", "J")
            }
            advanceCounter(1, 0)
            return true
        }
        return false
    }

    func encodeGer() -> Bool {
        if index > 0 && stringAt(1, "ER") {
            if ((index == 2 && isVowelAt(-1) && !isVowelAt(-2) &&
                 !stringAt(-2, "PAGER", "WAGER", "NIGER", "ROGER", "LEGER", "CAGER") ||
                 stringAt(-2, "AUGER", "EAGER", "INGER", "YAGER")) ||
                stringAt(-3, "SEEGER", "JAEGER", "GEIGER", "KRUGER", "SAUGER", "BURGER",
                        "MEAGER", "MARGER", "RIEGER", "YAEGER", "STEGER", "PRAGER", "SWIGER", "YERGER", "TORGER",
                        "FERGER", "HILGER", "ZEIGER", "YARGER", "COWGER", "CREGER", "KROGER", "KREGER", "GRAGER",
                        "STIGER", "BERGER") ||
                stringAtEnd(-3, "BERGER") ||
                stringAt(-4, "KREIGER", "KRUEGER", "METZGER", "KRIEGER", "KROEGER", "STEIGER",
                        "DRAEGER", "BUERGER", "BOERGER", "FIBIGER") ||
                (stringAt(-3, "BARGER") && index > 4) ||
                (stringAt(0, "GERBER") && index > 0) ||
                stringAt(-5, "SCHWAGER", "LYBARGER", "SPRENGER", "GALLAGER", "WILLIGER") ||
                stringStart("HARGER") ||
                stringExact("AGER", "EGER") ||
                stringAt(-1, "YGERNE") ||
                stringAt(-6, "SCHWEIGER")) &&
               !(stringAt(-5, "BELLIGEREN") || stringStart("MARGERY") || stringAt(-3, "BERGERAC")) {

                if isSlavoGermanic() {
                    metaphAddExactApprox("G", "K")
                } else {
                    metaphAddExactApproxAlt("G", "J", "K", "J")
                }
            } else {
                metaphAddExactApproxAlt("J", "G", "J", "K")
            }
            advanceCounter(1, 0)
            return true
        }
        return false
    }

    func encodeGel() -> Bool {
        if stringAt(1, "EL") && index > 0 {
            if (input.count == 5 && isVowelAt(-1) && !isVowelAt(-2) && !stringAt(-2, "NIGEL", "RIGEL")) ||
               stringAt(-2, "ENGEL", "HEGEL", "NAGEL", "VOGEL") ||
               stringAt(-3, "MANGEL", "WEIGEL", "FLUGEL", "RANGEL", "HAUGEN", "RIEGEL", "VOEGEL") ||
               stringAt(-4, "SPEIGEL", "STEIGEL", "WRANGEL", "SPIEGEL", "DANEGELD") {

                if isSlavoGermanic() {
                    metaphAddExactApprox("G", "K")
                } else {
                    metaphAddExactApproxAlt("G", "J", "K", "J")
                }
            } else {
                metaphAddExactApproxAlt("J", "G", "J", "K")
            }
            advanceCounter(1, 0)
            return true
        }
        return false
    }

    func encodeNonInitialGFrontVowel() -> Bool {
        if stringAt(1, "E", "I", "Y") {
            if stringAtEnd(0, "GE") {
                if stringStart("INGE", "LAGE", "HAGE", "LANGE", "SYNGE", "BENGE", "RUNGE", "HELGE",
                              "BYRGE", "BIRGE", "BERGE", "HAUGE", "RENEGE", "STONGE", "STANGE", "PRANGE", "KRESGE") {
                    if isSlavoGermanic() {
                        metaphAddExactApprox("G", "K")
                    } else {
                        metaphAddExactApproxAlt("G", "J", "K", "J")
                    }
                } else {
                    metaphAdd("J")
                }
            } else {
                if internalHardG() {
                    if !stringAtStart(-2, "MC") || stringAtStart(-3, "MAC") {
                        if isSlavoGermanic() {
                            metaphAddExactApprox("G", "K")
                        } else {
                            metaphAddExactApproxAlt("G", "J", "K", "J")
                        }
                    }
                } else {
                    metaphAddExactApproxAlt("J", "G", "J", "K")
                }
            }
            advanceCounter(1, 0)
            return true
        }
        return false
    }

    func internalHardG() -> Bool {
        if !(index + 1 == lastIndex && charNextIs("E")) &&
           (internalHardNg() || internalHardGenGinGetGit() ||
            internalHardGOpenSyllable() || internalHardGOther()) {
            return true
        }
        return false
    }

    func internalHardNg() -> Bool {
        if (stringAt(-3, "DANG", "FANG", "SING") && !stringAt(-5, "DISINGEN")) ||
           stringStart("INGEB", "ENGEB") ||
           (stringAt(-3, "RING", "WING", "HANG", "LONG") &&
            !(stringAt(-4, "CRING", "FRING", "ORANG", "TWING", "CHANG", "PHANG") ||
              stringAt(-5, "SYRING") ||
              stringAt(-3, "RINGENC", "RINGENT", "LONGITU", "LONGEVI") ||
              stringAtEnd(0, "GELO", "GINO"))) ||
           (stringAt(-1, "NGY") &&
            !(stringAt(-3, "RANGY", "MANGY", "MINGY") || stringAt(-4, "SPONGY", "STINGY"))) {
            return true
        }
        return false
    }

    func internalHardGenGinGetGit() -> Bool {
        if (stringAt(-3, "FORGET", "TARGET", "MARGIT", "MARGET", "TURGEN", "BERGEN", "MORGEN",
                    "JORGEN", "HAUGEN", "JERGEN", "JURGEN", "LINGEN", "BORGEN", "LANGEN", "KLAGEN", "STIGER", "BERGER") &&
            !stringAt(0, "GENETIC", "GENESIS") && !stringAt(-4, "PLANGENT")) ||
           stringAtEnd(-3, "BERGIN", "FEAGIN", "DURGIN") ||
           (stringAt(-2, "ENGEN") && !stringAt(3, "DER", "ETI", "ESI")) ||
           stringAt(-4, "JUERGEN") ||
           stringStart("NAGIN", "MAGIN", "HAGIN") ||
           stringExact("ENGIN", "DEGEN", "LAGEN", "MAGEN", "NAGIN") ||
           (stringAt(-2, "BEGET", "BEGIN", "HAGEN", "FAGIN", "BOGEN", "WIGIN", "NTGEN", "EIGEN",
                    "WEGEN", "WAGEN") && !stringAt(-5, "OSPHAGEN")) {
            return true
        }
        return false
    }

    func internalHardGOpenSyllable() -> Bool {
        return stringAt(1, "EYE") ||
               stringAt(-2, "FOGY", "POGY", "YOGI", "MAGEE", "MCGEE", "HAGIO") ||
               stringAt(-1, "RGEY", "OGEY") ||
               stringAt(-3, "HOAGY", "STOGY", "PORGY") ||
               stringAt(-5, "CARNEGIE") ||
               stringAtEnd(-1, "OGEY", "OGIE")
    }

    func internalHardGOther() -> Bool {
        if (stringAt(0, "GETH", "GEAR", "GEIS", "GIRL", "GIVI", "GIVE", "GIFT", "GIRD", "GIRT", "GILV",
                    "GILD", "GELD") && !stringAt(-3, "GINGIV")) ||
           (stringAt(1, "ISH") && index > 0 && !stringStart("LARG")) ||
           (stringAt(-2, "MAGED", "MEGID") && index + 2 != lastIndex) ||
           stringAt(0, "GEZ") ||
           stringStart("WEGE", "HAGE", "VOEGE", "BERGE", "HELGE", "INGEBORG", "CORREGIDOR") ||
           (stringAtEnd(-2, "ONGEST", "UNGEST") && !stringAt(-3, "CONGEST")) ||
           stringExact("ENGE", "BOGY") ||
           stringAt(0, "GIBBON") ||
           (stringAt(0, "GILL") && (index + 3 == lastIndex || index + 4 == lastIndex) && !stringStart("STURGILL")) {
            return true
        }
        return false
    }

    func encodeGaToJ() -> Bool {
        if (stringAt(-3, "MARGARY", "MARGARI") && !stringAt(-3, "MARGARIT")) ||
           stringStart("GAOL") || stringAt(-2, "ALGAE") {
            metaphAddExactApproxAlt("J", "G", "J", "K")
            advanceCounter(1, 0)
            return true
        }
        return false
    }
}
