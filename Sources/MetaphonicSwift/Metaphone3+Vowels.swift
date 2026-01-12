// MARK: - Vowel Encoding

extension Metaphone3Encoder {

    // MARK: - Main Vowel Encoder

    /// Encodes vowels at the current position.
    func encodeVowels_() {
        if index == 0 {
            // All initial vowels map to 'A' as of Double Metaphone
            metaphAdd("A")
        } else if encodeVowels {
            if !charAt(0, "E") {
                if encodeSkipSilentUe() {
                    return
                }
                if encodeOSilent() {
                    return
                }
                // Encode all vowels and diphthongs to the same value
                metaphAdd("A")
            } else {
                encodeEPronounced()
            }
        }

        if !(!isVowelAt(-2) && stringAt(-1, "LEWA", "LEWO", "LEWI")) {
            index = skipVowels(index + 1)
        }
    }

    // MARK: - Silent UE

    /// Handles silent UE after Q or G.
    func encodeSkipSilentUe() -> Bool {
        // Always silent except for cases listed below
        if (stringAt(-1, "QUE", "GUE") &&
            !stringStart("RISQUE", "PIROGUE", "ENRIQUE", "BARBEQUE", "PALENQUE", "APPLIQUE", "COMMUNIQUE") &&
            !stringAt(-3, "ARGUE", "SEGUE")) &&
            index > 1 &&
            ((index + 1 == lastIndex) || stringStart("JACQUES")) {

            index = skipVowels(index)
            return true
        }
        return false
    }

    // MARK: - E Pronounced

    /// Encodes cases where non-initial 'E' is pronounced, taking care to detect
    /// unusual cases from the Greek. Only executed if non-initial vowel encoding is on.
    func encodeEPronounced() {
        // Special cases with two pronunciations: 'agape', 'lame', 'resume'
        if stringExact("LAME", "SAKE", "PATE", "AGAPE") ||
           (stringStart("RESUME") && index == 5) {
            metaphAddAlt(nil, "A")
            return
        }

        // Special case "inge" => 'INGA', 'INJ'
        if stringExact("INGE") {
            metaphAddAlt("A", nil)
            return
        }

        // Special cases with two pronunciations
        // Special handling due to the difference in the pronunciation of the '-D'
        if index == 5 && stringStart("BLESSED", "LEARNED") {
            metaphAddExactApproxAlt("D", "AD", "T", "AT")
            index += 1
            return
        }

        // Encode all vowels and diphthongs to the same value
        if (!encodeESilent() && !flagAlInversion && !encodeSilentInternalE()) ||
           encodeEPronouncedExceptions() {
            metaphAdd("A")
        }

        // Now that we've visited the vowel in question
        flagAlInversion = false
    }

    // MARK: - O Silent

    /// Handles silent O in "iron".
    func encodeOSilent() -> Bool {
        // If "iron" at beginning or end of word and not "irony"
        if charAt(0, "O") && stringAt(-2, "IRON") {
            if (stringStart("IRON") || stringAtEnd(-2, "IRON")) && !stringAt(-2, "IRONIC") {
                return true
            }
        }
        return false
    }

    // MARK: - E Silent

    /// Detects silent final E.
    func encodeESilent() -> Bool {
        if encodeEPronouncedAtEnd() {
            return false
        }

        // 'E' silent when last letter
        if index == lastIndex ||
           // Also silent if before plural 's' or past tense or participle 'd'
           // e.g. 'grapes' and 'banished' => PNXT
           (index > 1 && index + 1 == lastIndex && stringAt(1, "S", "D") &&
            // And not e.g. "nested", "rises", or "pieces" => RASAS
            !(stringAt(-1, "TED", "SES", "CES") ||
              stringStart("ABED", "IMED", "JARED", "AHMED", "HAMED", "JAVED",
                         "NORRED", "MEDVED", "MERCED", "ALLRED", "KHALED", "RASHED", "MASJED",
                         "MOHAMED", "MOHAMMED", "MUHAMMED", "MOUHAMED", "ANTIPODES", "ANOPHELES"))) ||
           // e.g. 'wholeness', 'boneless', 'barely'
           stringAtEnd(1, "NESS", "LESS") ||
           (stringAtEnd(1, "LY") && !stringStart("CICELY")) {

            return true
        }
        return false
    }

    // MARK: - E Pronounced at End

    /// Tests for words where an 'E' at the end of the word is pronounced.
    ///
    /// Special cases, mostly from the Greek, Spanish, Japanese, Italian, and French
    /// words normally having an acute accent. Also, pronouns and articles.
    func encodeEPronouncedAtEnd() -> Bool {
        if index == lastIndex &&
           (stringAt(-6, "STROPHE") ||
            // If a vowel is before the 'E', vowel eater will have eaten it.
            // Otherwise, consonant + 'E' will need 'E' pronounced
            input.count == 2 ||
            (input.count == 3 && !isVowelAt(-index)) ||
            // These German name endings can be relied on to have the 'E' pronounced
            (stringAtEnd(-2, "BKE", "DKE", "FKE", "KKE", "LKE", "NKE", "MKE", "PKE", "TKE", "VKE", "ZKE") &&
             !stringStart("FINKE", "FUNKE", "FRANKE")) ||
            stringAtEnd(-4, "SCHKE") ||
            stringExact("ACME", "NIKE", "CAFE", "RENE", "LUPE", "JOSE", "ESME",
                       "LETHE", "CADRE", "TILDE", "SIGNE", "POSSE", "LATTE", "ANIME", "DOLCE", "CROCE",
                       "ADOBE", "OUTRE", "JESSE", "JAIME", "JAFFE", "BENGE", "RUNGE",
                       "CHILE", "DESME", "CONDE", "URIBE", "LIBRE", "ANDRE",
                       "HECATE", "PSYCHE", "DAPHNE", "PENSKE", "CLICHE", "RECIPE",
                       "TAMALE", "SESAME", "SIMILE", "FINALE", "KARATE", "RENATE", "SHANTE",
                       "OBERLE", "COYOTE", "KRESGE", "STONGE", "STANGE", "SWAYZE", "FUENTE",
                       "SALOME", "URRIBE",
                       "ECHIDNE", "ARIADNE", "MEINEKE", "PORSCHE", "ANEMONE", "EPITOME",
                       "SYNCOPE", "SOUFFLE", "ATTACHE", "MACHETE", "KARAOKE", "BUKKAKE",
                       "VICENTE", "ELLERBE", "VERSACE",
                       "PENELOPE", "CALLIOPE", "CHIPOTLE", "ANTIGONE", "KAMIKAZE", "EURIDICE",
                       "YOSEMITE", "FERRANTE",
                       "HYPERBOLE", "GUACAMOLE", "XANTHIPPE",
                       "SYNECDOCHE")) {
            return true
        }
        return false
    }

    // MARK: - Silent Internal E

    /// Detects silent internal E in certain word patterns.
    func encodeSilentInternalE() -> Bool {
        // 'olesen' but not 'olen', RAKE, BLAKE
        if (stringStart("OLE") && encodeESuffix(3)) ||
           (stringStart("BARE", "FIRE", "FORE", "GATE", "HAGE", "HAVE",
                       "HAZE", "HOLE", "CAPE", "HUSE", "LACE", "LINE",
                       "LIVE", "LOVE", "MORE", "MOSE", "MORE", "NICE",
                       "RAKE", "ROBE", "ROSE", "SISE", "SIZE", "WARE",
                       "WAKE", "WISE", "WINE") && encodeESuffix(4)) ||
           (stringStart("BLAKE", "BRAKE", "BRINE", "CARLE", "CLEVE", "DUNNE",
                       "HEDGE", "HOUSE", "JEFFE", "LUNCE", "STOKE", "STONE",
                       "THORE", "WEDGE", "WHITE") && encodeESuffix(5)) ||
           (stringStart("BRIDGE", "CHEESE") && encodeESuffix(6)) ||
           stringAt(-5, "CHARLES") {
            return true
        }
        return false
    }

    /// Checks for silent E suffix patterns.
    func encodeESuffix(_ at: Int) -> Bool {
        // E_Silent_Suffix && !E_Pronouncing_Suffix
        if index == at - 1 && input.count > at + 1 &&
           (isVowelAt(-index + at + 1) ||
            (stringAt(-index + at, "ST", "SL") && input.count > at + 2)) {

            // Now filter endings that will cause the 'E' to be pronounced
            // e.g. 'bridgewood' - the other vowels will get eaten up so we need to put one in here
            // e.g. 'bridgette', 'olena', 'bridget'
            if stringAtEnd(-index + at, "T", "R", "TA", "TT", "NA", "NO", "NE",
                          "RS", "RE", "LA", "AU", "RO", "RA", "TTE", "LIA", "NOW", "ROS", "RAS",
                          "WOOD", "WATER", "WORTH") {
                return false
            }
            return true
        }
        return false
    }

    // MARK: - E Pronounced Exceptions

    /// Exceptions where 'E' is pronounced where it usually wouldn't be,
    /// and also some cases where 'LE' transposition rules don't apply.
    func encodeEPronouncedExceptions() -> Bool {
        // Greek names e.g. "herakles" or Hispanic names e.g. "robles", where 'E' is pronounced
        if (index + 1 == lastIndex &&
            (stringAtEnd(-3, "OCLES", "ACLES", "AKLES") ||
             stringStart("INES",
                        "LOPES", "ESTES", "GOMES", "NUNES", "ALVES", "ICKES",
                        "INNES", "PERES", "WAGES", "NEVES", "BENES", "DONES",
                        "CORTES", "CHAVES", "VALDES", "ROBLES", "TORRES", "FLORES", "BORGES",
                        "NIEVES", "MONTES", "SOARES", "VALLES", "GEDDES", "ANDRES", "VIAJES",
                        "CALLES", "FONTES", "HERMES", "ACEVES", "BATRES", "MATHES",
                        "DELORES", "MORALES", "DOLORES", "ANGELES", "ROSALES", "MIRELES", "LINARES",
                        "PERALES", "PAREDES", "BRIONES", "SANCHES", "CAZARES", "REVELES", "ESTEVES",
                        "ALVARES", "MATTHES", "SOLARES", "CASARES", "CACERES", "STURGES", "RAMIRES",
                        "FUNCHES", "BENITES", "FUENTES", "PUENTES", "TABARES", "HENTGES", "VALORES",
                        "GONZALES", "MERCEDES", "FAGUNDES", "JOHANNES", "GONSALES", "BERMUDES",
                        "CESPEDES", "BETANCES", "TERRONES", "DIOGENES", "CORRALES", "CABRALES",
                        "MARTINES", "GRAJALES",
                        "CERVANTES", "FERNANDES", "GONCALVES", "BENEVIDES", "CIFUENTES", "SIFUENTES",
                        "SERVANTES", "HERNANDES", "BENAVIDES",
                        "ARCHIMEDES", "CARRIZALES", "MAGALLANES"))) ||
           stringAt(-2, "FRED", "DGES", "DRED", "GNES") ||
           stringAt(-5, "PROBLEM", "RESPLEN") ||
           stringAt(-4, "REPLEN") ||
           stringAt(-3, "SPLE") {
            return true
        }
        return false
    }
}
