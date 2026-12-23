/// Offline converter ensuring custom mantra titles are always stored and shown
/// in Hindi (Devanagari script).
///
/// Strategy:
/// 1. Preserves any Devanagari characters, digits, and punctuation verbatim.
/// 2. Matches well-known sacred/devotional words and common English title words
///    to authentic Hindi/Sanskrit spellings (e.g., `om` -> `ॐ`, `shiva` -> `शिव`,
///    `morning` -> `प्रातः`).
/// 3. Phonetic Hinglish/Latin -> Devanagari transliteration for any other word
///    so zero Latin characters remain.
class DevanagariConverter {
  DevanagariConverter._();

  static final RegExp _latinPattern = RegExp(r'[A-Za-z]');
  static final RegExp _tokenPattern = RegExp(r"([A-Za-z]+|[^A-Za-z]+)");

  /// Returns true when [text] contains any English/Latin letters (`A-Z`, `a-z`).
  static bool hasLatin(String text) => _latinPattern.hasMatch(text);

  /// Returns true when [text] contains any Devanagari character.
  static bool hasDevanagari(String text) =>
      RegExp(r'[\u0900-\u097F]').hasMatch(text);

  /// Converts any Latin/English/Hinglish text into Hindi Devanagari script.
  /// Existing Devanagari text is preserved unchanged.
  static String toHindi(String input) {
    final trimmed = input.trim();
    if (trimmed.isEmpty) return '';
    if (!hasLatin(trimmed)) return trimmed;

    final buffer = StringBuffer();
    for (final match in _tokenPattern.allMatches(trimmed)) {
      final token = match.group(0)!;
      if (_latinPattern.hasMatch(token)) {
        buffer.write(_convertWord(token));
      } else {
        buffer.write(token);
      }
    }
    return buffer.toString().replaceAll(RegExp(r'[ \t]{2,}'), ' ').trim();
  }

  static String _convertWord(String rawWord) {
    final lower = rawWord.toLowerCase();
    final dict = _sacredDictionary[lower];
    if (dict != null) return dict;

    return _transliteratePhonetic(lower);
  }

  /// Authentic Devanagari spellings for devotional, deity, and common title words.
  static const Map<String, String> _sacredDictionary = {
    // Sacred syllables & seed mantras
    'om': 'ॐ',
    'aum': 'ॐ',
    'soham': 'सोऽहम्',
    'hrim': 'ह्रीं',
    'hreem': 'ह्रीं',
    'shrim': 'श्रीं',
    'shreem': 'श्रीं',
    'klim': 'क्लीं',
    'kleem': 'क्लीं',
    'aim': 'ऐं',
    'gam': 'गं',
    'hum': 'हूं',
    'phat': 'फट्',
    'swaha': 'स्वाहा',
    'svaha': 'स्वाहा',
    'svah': 'स्वः',
    'bhur': 'भूर्',
    'bhuvah': 'भुवः',

    // Salutations & common mantra words
    'shri': 'श्री',
    'sri': 'श्री',
    'shree': 'श्री',
    'namah': 'नमः',
    'namo': 'नमो',
    'namaste': 'नमस्ते',
    'jai': 'जय',
    'jay': 'जय',
    'jaya': 'जय',
    'hare': 'हरे',
    'har': 'हर',
    'mantra': 'मंत्र',
    'mahamantra': 'महामंत्र',
    'mool': 'मूल',
    'mul': 'मूल',
    'beej': 'बीज',
    'bij': 'बीज',
    'stotra': 'स्तोत्र',
    'stotram': 'स्तोत्रम्',
    'chalisa': 'चालीसा',
    'aarti': 'आरती',
    'arti': 'आरती',
    'bhajan': 'भजन',
    'kirtan': 'कीर्तन',
    'shloka': 'श्लोक',
    'sloka': 'श्लोक',
    'sankalpa': 'संकल्प',
    'sankalp': 'संकल्प',
    'dhyan': 'ध्यान',
    'dhyana': 'ध्यान',
    'prarthana': 'प्रार्थना',
    'puja': 'पूजा',
    'pooja': 'पूजा',
    'jap': 'जप',
    'japa': 'जप',
    'jaap': 'जाप',
    'naam': 'नाम',
    'nam': 'नाम',
    'mala': 'माला',
    'dhun': 'धुन',
    'vani': 'वाणी',
    'path': 'पाठ',
    'paath': 'पाठ',
    'suprabhatam': 'सुप्रभातम्',
    'sharanam': 'शरणम्',
    'satyam': 'सत्यं',
    'sundaram': 'सुंदरम्',
    'anand': 'आनंद',
    'ananda': 'आनंद',
    'shanti': 'शांति',
    'shantih': 'शांतिः',
    'mukti': 'मुक्ति',
    'moksha': 'मोक्ष',
    'bhakti': 'भक्ति',
    'prem': 'प्रेम',
    'kripa': 'कृपा',
    'gyan': 'ज्ञान',
    'dharma': 'धर्म',
    'karma': 'कर्म',
    'yoga': 'योग',
    'yog': 'योग',
    'dhimahi': 'धीमहि',
    'devasya': 'देवस्य',
    'bhargo': 'भर्गो',
    'varenyam': 'वरेण्यं',
    'prachodayat': 'प्रचोदयात्',
    'dhiyo': 'धियो',
    'nah': 'नः',
    'bhagavate': 'भगवते',

    // Shiva
    'shiva': 'शिव',
    'shiv': 'शिव',
    'shivaya': 'शिवाय',
    'shivay': 'शिवाय',
    'mahadev': 'महादेव',
    'mahadeva': 'महादेव',
    'shambhu': 'शम्भु',
    'shankar': 'शंकर',
    'shankara': 'शंकर',
    'bholenath': 'भोलेनाथ',
    'bhole': 'भोले',
    'neelkanth': 'नीलकंठ',
    'rudra': 'रुद्र',
    'nataraja': 'नटराज',
    'mrityunjaya': 'मृत्युंजय',
    'mahamrityunjaya': 'महामृत्युंजय',
    'kedarnath': 'केदारनाथ',
    'kashi': 'काशी',
    'vishwanath': 'विश्वनाथ',

    // Vishnu, Krishna & Ram
    'ram': 'राम',
    'rama': 'राम',
    'shriram': 'श्रीराम',
    'sita': 'सीता',
    'seeta': 'सीता',
    'raghav': 'राघव',
    'raghupati': 'रघुपति',
    'ayodhya': 'अयोध्या',
    'krishna': 'कृष्ण',
    'radhe': 'राधे',
    'radha': 'राधा',
    'govind': 'गोविंद',
    'govinda': 'गोविंद',
    'gopal': 'गोपाल',
    'gopala': 'गोपाल',
    'vasudeva': 'वासुदेव',
    'vasudev': 'वासुदेव',
    'narayan': 'नारायण',
    'narayana': 'नारायण',
    'vishnu': 'विष्णु',
    'hari': 'हरि',
    'keshav': 'केशव',
    'madhav': 'माधव',
    'murlidhar': 'मुरलीधर',
    'kanha': 'कान्हा',
    'achyutam': 'अच्युतम्',
    'damodar': 'दामोदर',
    'vitthal': 'विट्ठल',
    'jagannath': 'जगन्नाथ',
    'venkateswara': 'वेंकटेश्वर',

    // Hanuman & Ganesh
    'hanuman': 'हनुमान',
    'bajrang': 'बजरंग',
    'maruti': 'मारुति',
    'pawanputra': 'पवनपुत्र',
    'ganesh': 'गणेश',
    'ganesha': 'गणेश',
    'ganpati': 'गणपति',
    'ganapati': 'गणपति',
    'gajanana': 'गजानन',
    'vinayak': 'विनायक',
    'vinayaka': 'विनायक',
    'vakratunda': 'वक्रतुंड',
    'vighnaharta': 'विघ्नहर्ता',

    // Devi & other deities
    'durga': 'दुर्गा',
    'kali': 'काली',
    'lakshmi': 'लक्ष्मी',
    'laxmi': 'लक्ष्मी',
    'saraswati': 'सरस्वती',
    'parvati': 'पार्वती',
    'gauri': 'गौरी',
    'devi': 'देवी',
    'mata': 'माता',
    'maa': 'माँ',
    'ambika': 'अंबिका',
    'bhavani': 'भवानी',
    'chamunda': 'चामुंडा',
    'gayatri': 'गायत्री',
    'tulasi': 'तुलसी',
    'tulsi': 'तुलसी',
    'brahma': 'ब्रह्मा',
    'surya': 'सूर्य',
    'aditya': 'आदित्य',
    'agni': 'अग्नि',
    'indra': 'इंद्र',
    'shani': 'शनि',
    'navagraha': 'नवग्रह',
    'guru': 'गुरु',
    'sai': 'साईं',
    'baba': 'बाबा',
    'swami': 'स्वामी',
    'dattatreya': 'दत्तात्रेय',
    'murugan': 'मुरुगन',
    'kartikeya': 'कार्तिकेय',
    'ayyappa': 'अय्यप्पा',
    'buddha': 'बुद्ध',
    'mahavir': 'महावीर',

    // Helpful English title words
    'morning': 'प्रातः',
    'evening': 'संध्या',
    'night': 'रात्रि',
    'daily': 'दैनिक',
    'peace': 'शांति',
    'prayer': 'प्रार्थना',
    'chant': 'जाप',
    'chants': 'जाप',
    'my': 'मेरा',
    'sacred': 'पवित्र',
    'lord': 'प्रभु',
    'god': 'भगवान',
    'love': 'प्रेम',
    'light': 'प्रकाश',
    'mind': 'मन',
    'soul': 'आत्मा',
    'heart': 'हृदय',
    'healing': 'आरोग्य',
    'strength': 'शक्ति',
    'wisdom': 'ज्ञान',
    'grace': 'कृपा',
    'meditation': 'ध्यान',
    'temple': 'मंदिर',
    'sunrise': 'सूर्योदय',
    'dawn': 'भोर',
    'blessings': 'आशीर्वाद',
    'blessing': 'आशीर्वाद',
    'protection': 'रक्षा',
    'devotion': 'भक्ति',
    'calm': 'शांत',
    'quiet': 'मौन',
    'stillness': 'स्थिरता',
    'new': 'नया',
    'special': 'विशेष',
    'personal': 'व्यक्तिगत',
    'for': 'के लिए',
    'of': 'का',
    'and': 'और',
    'the': '',
    'song': 'गीत',
    'music': 'संगीत',
    'audio': 'ऑडियो',
    'voice': 'स्वर',
    'test': 'परीक्षण',
    'hello': 'नमस्ते',
  };

  static const Map<String, String> _consonants = {
    'ksh': 'क्ष',
    'chh': 'छ',
    'gya': 'ज्ञा',
    'gy': 'ज्ञ',
    'kh': 'ख',
    'gh': 'घ',
    'ch': 'च',
    'jh': 'झ',
    'th': 'थ',
    'dh': 'ध',
    'ph': 'फ',
    'bh': 'भ',
    'sh': 'श',
    'tr': 'त्र',
    'ny': 'न्य',
    'k': 'क',
    'g': 'ग',
    'c': 'क',
    'j': 'ज',
    't': 'त',
    'd': 'द',
    'n': 'न',
    'p': 'प',
    'f': 'फ',
    'b': 'ब',
    'm': 'म',
    'y': 'य',
    'r': 'र',
    'l': 'ल',
    'v': 'व',
    'w': 'व',
    's': 'स',
    'h': 'ह',
    'z': 'ज',
    'q': 'क',
    'x': 'क्स',
  };

  static const Map<String, String> _independentVowels = {
    'aa': 'आ',
    'ee': 'ई',
    'ii': 'ई',
    'oo': 'ऊ',
    'uu': 'ऊ',
    'ai': 'ऐ',
    'ei': 'ए',
    'au': 'औ',
    'ou': 'औ',
    'a': 'अ',
    'i': 'इ',
    'u': 'उ',
    'e': 'ए',
    'o': 'ओ',
  };

  static const Map<String, String> _matras = {
    'aa': 'ा',
    'ee': 'ी',
    'ii': 'ी',
    'oo': 'ू',
    'uu': 'ू',
    'ai': 'ै',
    'ei': 'े',
    'au': 'ौ',
    'ou': 'ौ',
    'a': '',
    'i': 'ि',
    'u': 'ु',
    'e': 'े',
    'o': 'ो',
  };

  static String _transliteratePhonetic(String word) {
    final out = StringBuffer();
    int i = 0;
    final len = word.length;
    bool prevWasConsonant = false;

    while (i < len) {
      // Handle 'n' / 'm' before consonant as anusvara (ं) when not word-initial.
      if (i > 0 &&
          (word[i] == 'n' || word[i] == 'm') &&
          !prevWasConsonant &&
          i + 1 < len &&
          _isConsonantStart(word, i + 1) &&
          !(word[i] == 'n' && word[i + 1] == 'y')) {
        out.write('ं');
        i += 1;
        prevWasConsonant = false;
        continue;
      }

      // Try consonant clusters longest-first (3 -> 2 -> 1).
      final cons = _matchLongest(word, i, _consonants, maxLen: 3);
      if (cons != null) {
        final (token, dev) = cons;
        // Special handling for `gya` which includes vowel `a`
        if (token == 'gya') {
          out.write(dev);
          i += token.length;
          prevWasConsonant = false;
          continue;
        }
        // If previous was consonant without a vowel, join with virama (्).
        if (prevWasConsonant) {
          out.write('्');
        }
        out.write(dev);
        i += token.length;

        // Check immediately following vowel/matra.
        final matra = _matchLongest(word, i, _matras, maxLen: 2);
        if (matra != null) {
          final (vToken, vDev) = matra;
          out.write(vDev);
          i += vToken.length;
          prevWasConsonant = false;
        } else {
          prevWasConsonant = true;
        }
        continue;
      }

      // Try independent vowel (longest-first 2 -> 1).
      final vowel = _matchLongest(word, i, _independentVowels, maxLen: 2);
      if (vowel != null) {
        final (vToken, vDev) = vowel;
        out.write(vDev);
        i += vToken.length;
        prevWasConsonant = false;
        continue;
      }

      // Skip any unrecognized character so zero Latin letters remain.
      i += 1;
      prevWasConsonant = false;
    }

    return out.toString();
  }

  static bool _isConsonantStart(String word, int index) {
    final c = word[index];
    return !'aeiou'.contains(c);
  }

  static (String, String)? _matchLongest(
    String word,
    int index,
    Map<String, String> table, {
    required int maxLen,
  }) {
    for (int l = maxLen; l >= 1; l--) {
      if (index + l <= word.length) {
        final sub = word.substring(index, index + l);
        final hit = table[sub];
        if (hit != null) {
          return (sub, hit);
        }
      }
    }
    return null;
  }
}
