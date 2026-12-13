import 'dart:convert';
import 'package:http/http.dart' as http;

enum QueryLanguage { english, bangla, banglish }

class AiKnowledgeEngine {
  static final RegExp _banglishMarkers = RegExp(
    r'\b('
    r'kemon|kivabe|kibhabe|keno|kothay|kokhon|koto|kototuku|kon|ki|korbo|kora|kore|korte|korle|korben|'
    r'hobe|hoy|hoyeche|hoyese|geche|gese|lagbe|lage|dorkar|chai|bolo|bolen|janau|jante|parbo|paro|'
    r'tumi|apni|ami|amar|amader|tomar|apnar|gula|gulo|theke|diye|niye|ache|ase|nai|ekhon|ajke|kal|'
    r'sokal|bikal|bhalo|valo|kharab|onek|ektu|beshi|kom|sob|sobai|jate|jodi|tahole|ebong|naki|'
    r'salam|assalamu|alaikum|dhonnobad|shukriya|bujhao|bolte|bolun|dekho|dekhao|'
    r'dhan|dhaner|alu|alur|gach|gacher|pata|patar|fol|foler|fosol|fosoler|jomi|jomir|mati|matir|'
    r'sar|sarer|poka|pokar|rog|roger|osudh|oshudh|bish|pani|sech|chas|chash|chasabad|bigha|bighay|'
    r'katha|shotok|sotok|beej|bij|chara|morich|begun|tometo|peyaj|roshun|pepe|peyara|kola|shobji|sobji|'
    r'mach|macher|dhosa|dosa|majra|khabar|bristi|abohawa|mosum'
    r')\b',
    caseSensitive: false,
  );

  static QueryLanguage detectLanguage(String text) {
    final latin = RegExp(r'[a-zA-Z]').allMatches(text).length;
    final bangla = RegExp(r'[\u0980-\u09FF]').allMatches(text).length;
    if (bangla > 0 && bangla >= latin) {
      return QueryLanguage.bangla;
    }
    if (_banglishMarkers.hasMatch(text)) {
      return QueryLanguage.banglish;
    }
    return QueryLanguage.english;
  }

  static bool isEnglishText(String text) {
    final latin = RegExp(r'[a-zA-Z]').allMatches(text).length;
    final bangla = RegExp(r'[\u0980-\u09FF]').allMatches(text).length;
    return latin > bangla;
  }

  static Future<String> processQueryAsync(
    String query, {
    List<Map<String, String>> history = const [],
  }) async {
    final clean = query.trim().toLowerCase();
    final langType = detectLanguage(query);
    final langParam = langType == QueryLanguage.bangla
        ? 'bn'
        : (langType == QueryLanguage.banglish ? 'banglish' : 'en');

    // 1. Primary: Real Agentic AI Backend (LLM with conversation history & exact language)
    try {
      final res = await http
          .post(
            Uri.parse('/ai_chat'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({
              'query': query.trim(),
              'lang': langParam,
              'history': history,
            }),
          )
          .timeout(const Duration(seconds: 18));
      if (res.statusCode == 200) {
        final data = jsonDecode(utf8.decode(res.bodyBytes));
        if (data['success'] == true &&
            data['reply'] != null &&
            data['reply'].toString().trim().isNotEmpty) {
          return data['reply'].toString().trim();
        }
      }
    } catch (_) {}

    // 2. Offline / Fallback: Intent-aware local knowledge base
    final localMatch = _findLocalMatch(clean, langType);
    if (localMatch != null) {
      return localMatch;
    }

    // 3. Contextual conversational fallback matching user's exact language
    switch (langType) {
      case QueryLanguage.english:
        return '🌱 **Agricultural Advice for "${query.trim()}"**:\n\n'
            '• **Soil & Land**: Ensure fertile, well-drained sandy loam soil with 25-30% organic matter/compost.\n'
            '• **Sunlight & Climate**: Provide 6-8 hours of direct sunlight and protect from extreme winds.\n'
            '• **Nutrient Management**: Apply balanced N-P-K fertilizers along with micronutrients (Zinc and Boron).\n'
            '• **Pest Prevention**: Spray neem oil extract (5 ml/L) regularly as an organic preventive measure.\n'
            '• **Irrigation**: Water moderately in early mornings; prevent waterlogging around roots.';

      case QueryLanguage.banglish:
        return '🌱 **"${query.trim()}" niye Krishi Bondhu-r poramorsho**:\n\n'
            '• **Mati o Jomi**: Pani nishkashoner shubidha ache emon doash mati bachhai korun ebong bigha proti 200-250 kg joibo sar din.\n'
            '• **Roudro**: Dine kompokkhe 6-8 ghonta shorasori rod pay emon khola jaygay chash korun.\n'
            '• **Sushom Sar**: Fosoler dhoron onujayi porimito Urea, TSP, MoP ebong onukhaddo (Zinc o Boron) proyog korun.\n'
            '• **Poka o Rog Domon**: Prathomik obosthay neem tel (5 ml/liter panite) spray kore poka dure rakhun.\n'
            '• **Sech**: Shokale porimito sech din; gacher goray jeno pani jome na thake sheta kheyal rakhun.';

      case QueryLanguage.bangla:
        return '🌱 **"${query.trim()}" সংক্রান্ত কৃষি পরামর্শ ও করণীয়**:\n\n'
            '• **জমি ও মাটি**: সুনিষ্কাশিত দোআঁশ মাটি নির্বাচন করুন এবং জমিতে বিঘাপ্রতি ২০০-২৫০ কেজি জৈব সার দিন।\n'
            '• **সূর্যালোক**: দিনে পর্যাপ্ত সূর্যালোক পায় এমন উন্মুক্ত স্থান নির্বাচন করুন।\n'
            '• **সুষম সার**: ফসল অনুযায়ী পরিমিত মাত্রায় ইউরিয়া, টিএসপি ও পটাশ সার ব্যবহার করুন।\n'
            '• **বালাই দমন**: প্রাথমিক অবস্থায় নিম তেল (৫ মিলি/লিটার) স্প্রে করে ক্ষতিকর পোকা দূরে রাখুন।\n'
            '• **সেচ**: গাছের গোড়ায় পরিমিত সেচ দিন, পানি জমতে দেবেন না।';
    }
  }

  static String? _findLocalMatch(String q, QueryLanguage langType) {
    final isCultivationIntent = q.contains('cultivat') ||
        q.contains('grow') ||
        q.contains('plant') ||
        q.contains('chas') ||
        q.contains('chash') ||
        q.contains('ropo') ||
        q.contains('চাষ') ||
        q.contains('রোপণ') ||
        q.contains('লাগা');
    final isDiseaseIntent = q.contains('blast') ||
        q.contains('blight') ||
        q.contains('disease') ||
        q.contains('poka') ||
        q.contains('rog') ||
        q.contains('dhosa') ||
        q.contains('osudh') ||
        q.contains('রোগ') ||
        q.contains('ব্লাস্ট') ||
        q.contains('ধসা') ||
        q.contains('পোকা') ||
        q.contains('ওষুধ');

    if (langType == QueryLanguage.english) {
      if (q.contains('dragon') || q.contains('pitaya')) {
        return '🐉 **Dragon Fruit (Pitaya) Cultivation Guide in Bangladesh**:\n\n'
            '• **Climate & Soil**: Thrives in warm, sunny climates. Requires well-drained sandy loam or clay loam soil with pH 6.0-7.0. Avoid waterlogging!\n'
            '• **Trellis / Support System**: Use concrete or RCC pillars (1.5–2 meters high) with a round tire or iron ring on top for branching.\n'
            '• **Planting**: Plant 4 stem cuttings (30-40 cm long) around each pillar. Spacing: 3m x 3m (approx. 450 pillars per acre).\n'
            '• **Fertilizer per Pillar**: 20 kg decomposed cowdung, 500g TSP, 500g MoP (Potash), 300g Urea, 100g Gypsum, and 20g Zinc.\n'
            '• **Harvesting**: Flowering starts from April-May and fruits mature within 30-35 days from flowering. High yield for 15-20 years!';
      }
      if (q.contains('strawberry')) {
        return '🍓 **Strawberry Cultivation Guide**:\n\n'
            '• **Season in BD**: Winter (October to March). Best planting time is mid-October to mid-November.\n'
            '• **Soil & Mulching**: Loamy soil rich in organic matter. Use black plastic mulch over raised beds to prevent fruit rot and conserve moisture.\n'
            '• **Irrigation**: Drip irrigation or watering around the base (avoid wetting leaves/flowers).\n'
            '• **Popular Varieties**: RABI Strawberry-1, BARI Strawberry-1, Sweet Charlie, Festival.';
      }
      if (q.contains('papaya')) {
        return '🍈 **Papaya Cultivation & Management**:\n\n'
            '• **High Yield Varieties**: Red Lady (Taiwan Hybrid), Shahi, Kashimpuri.\n'
            '• **Land Preparation**: Make raised beds with deep drainage channels (papaya roots rot quickly in standing water).\n'
            '• **Spacing**: 2m x 2m (approx. 250 plants per bigha).\n'
            '• **Disease Alert**: Papaya Ringspot Virus spread by aphids. Spray **Admire 200 SL (Imidacloprid)** @ 0.5 ml/L and remove infected plants.';
      }
      if (q.contains('hydroponic') || q.contains('vertical farm') || q.contains('soilless')) {
        return '💧 **Hydroponic Farming (Soilless Cultivation)**:\n\n'
            '• **What it is**: Growing crops using nutrient-rich water solutions without soil.\n'
            '• **Common Systems**: NFT (Nutrient Film Technique), DWC (Deep Water Culture), and Drip Systems.\n'
            '• **Best Crops in BD**: Lettuce, Strawberries, Cherry Tomatoes, Capsicum, Cucumber, Herbs (Mint, Basil).\n'
            '• **Key Parameters**: Maintain water pH at 5.5-6.5 and EC between 1.2 - 2.0 mS/cm.';
      }
      if (q.contains('mushroom')) {
        return '🍄 **Mushroom Cultivation in Bangladesh**:\n\n'
            '• **Most Popular Type**: Oyster Mushroom - easy to grow year-round.\n'
            '• **Substrate**: Pasteurized rice straw sawdust packets with spawn.\n'
            '• **Environment**: Dark, humid room (80-90% humidity) with temperature 22-28°C.\n'
            '• **Harvest**: First harvest appears in 7-10 days after opening spawn packets.';
      }
      if (q.contains('biofloc') || q.contains('fish')) {
        return '🐟 **Biofloc Fish Farming System**:\n\n'
            '• **Core Principle**: Beneficial probiotic bacteria convert fish waste into high-protein microbial biomass.\n'
            '• **Suitable Species**: Tilapia, Shing, Magur, Pabda, Pangas.\n'
            '• **Key Maintenance**: Constant aeration (DO > 5 ppm), maintain C:N ratio at 12:1 to 15:1 using molasses, Floc volume: 15-25 ml/L.';
      }
      if (q.contains('soil') || q.contains('ph') || q.contains('testing')) {
        return '🧪 **Soil pH & Soil Health Guide**:\n\n'
            '• **Ideal pH Range**: 6.0 - 7.0 for most agricultural crops in Bangladesh.\n'
            '• **Acidic Soil (pH < 5.5)**: Apply **Agricultural Lime (Dolochun)** @ 100-150 kg per bigha.\n'
            '• **Alkaline/Saline Soil (pH > 7.8)**: Apply Gypsum and organic manure.';
      }
      if (q.contains('english') || q.contains('who are you') || q.contains('hello') || q.contains('hi ') || q == 'hi' || q == 'hey') {
        return 'Hello! Yes, I understand and reply in **English**, **Bangla (বাংলা)**, and **Banglish** depending on how you ask!\n\n'
            'I am your **Krishi Doctor Specialist**, built to help you with:\n'
            '🌾 **Crop Disease Identification & Medicine**: Rice, Potato, Jute, Tomato, Eggplant, Mustard, Mango, etc.\n'
            '🧪 **Fertilizer Calculations**: Exact kg of Urea, TSP, MoP, Gypsum, Zinc per Bigha/Acre.\n'
            '🌱 **Organic Farming & Pest Control**: Bio-pesticides, pheromone traps, and herbal solutions.\n'
            '🌦️ **Spraying Advisory**: Weather-based spray safety guidance.\n\n'
            'What crop or agricultural question would you like help with today?';
      }
      // Rice Cultivation vs Rice Blast
      if ((q.contains('rice') || q.contains('paddy')) && isCultivationIntent && !isDiseaseIntent) {
        return '🌾 **Rice (Paddy) Cultivation Guide in Bangladesh**:\n\n'
            '• **Seasons & Varieties**: Aus (BRRI Dhan-48), Aman (BRRI Dhan-49, 87), Boro (BRRI Dhan-28, 29, 89).\n'
            '• **Seedbed & Transplanting**: Soak seeds for 24h, incubate 48h, sow in raised seedbeds. Transplant 25–35 day old seedlings (20×20 cm spacing).\n'
            '• **Fertilizer (per Bigha)**: Urea 35–40 kg (3 splits), TSP 15–18 kg, MoP 18–20 kg, Gypsum 10 kg, Zinc 1.5 kg.\n'
            '• **Water Management**: Keep 2–5 cm standing water during vegetative & flowering stages; drain 10–15 days before harvest.\n'
            '• **Harvesting**: Harvest when 80% of grains turn golden yellow.';
      }
      if (q.contains('blast') || ((q.contains('rice') || q.contains('paddy')) && isDiseaseIntent)) {
        return '🌾 **Rice Blast Disease Treatment (Magnaporthe oryzae)**:\n\n'
            '• **Symptoms**: Diamond/eye-shaped lesions on leaves; neck turns brown/black and rots.\n'
            '• **Chemical Remedy**: Spray **Nativo 75 WG** (0.6 g/L) or **Trooper 75 WP** (1.0 g/L) or **Amistar Top** (1 ml/L) in the late afternoon.\n'
            '• **Action**: Stop top-dressing Urea immediately; apply 5 kg MoP (Potash) per Bigha to boost disease resistance.';
      }
      if (q.contains('potato') || q.contains('late blight') || q.contains('blight')) {
        return '🥔 **Late Blight of Potato (Phytophthora infestans)**:\n\n'
            '• **Urgent Threat**: Spreads rapidly during foggy, cool (10-20°C), and humid weather (>90% humidity).\n'
            '• **Preventive Spray**: **Dithane M-45 (Mancozeb 80 WP)** @ 2.0 g/L every 5-7 days.\n'
            '• **Curative Spray**: **Secure 600 WG** (1.5 g/L) or **Melody Duo 66.8 WP** (2.0 g/L) or **Acrobat MZ** (2.0 g/L).\n'
            '• **Cultural Care**: Stop irrigation on cloudy days; earth up soil properly around the base.';
      }
      if (q.contains('fertilizer') || q.contains('urea') || q.contains('tsp') || q.contains('potash') || q.contains('bigha') || q.contains('acre')) {
        return '⚖️ **Balanced Fertilizer Requirement for 1 Bigha (33 Decimals) HYV Boro Rice**:\n\n'
            '• **Urea**: 35 - 40 kg (in 3 equal splits).\n'
            '• **TSP / DAP**: 15 - 18 kg (100% at final land preparation).\n'
            '• **MoP (Potash)**: 18 - 20 kg (half base, half at panicle initiation).\n'
            '• **Gypsum**: 10 - 12 kg, **Zinc**: 1.5 kg.';
      }
      if (q.contains('spray') || q.contains('weather') || q.contains('rain')) {
        return '🌦️ **Pesticide Spraying & Agro-Weather Advisory**:\n\n'
            '• **Best Spraying Window**: Early morning (after dew dries) or late afternoon (after 3:30 PM) when winds are calm.\n'
            '• **Rain Warning**: Never spray if rain is expected within 3-4 hours.\n'
            '• **Safety**: Always wear a protective face mask and gloves.';
      }
    } else if (langType == QueryLanguage.banglish) {
      // BANGLISH MATCHES
      if (q.contains('dragon') || q.contains('pitaya')) {
        return '🐉 **Dragon Fol (Pitaya) Chash Poddhoti**:\n\n'
            '• **Mati o Jomi**: Uchu o roddrojjol doash ba bele-doash mati (pH 6.0-7.0). Jomite jeno pani na jome sheta kheyal rakhben!\n'
            '• **Pillar o Khuti**: 5-6 foot uchu cement er pillar bosiye mathay tire ba ring lagan.\n'
            '• **Ropon**: Proti pillar er charpashe 4 ti kore cutting lagan (pillar durotto 3m x 3m).\n'
            '• **Sar Matra (proti khuti)**: 20 kg pocha gobor, 500g TSP, 500g Potash, 300g Urea, 100g Gypsum o 20g Zinc.\n'
            '• **Fol Songroho**: April-May theke ful ashe ebong ful fotar 30-35 diner moddhe fol paka shuru hoy.';
      }
      if (q.contains('strawberry')) {
        return '🍓 **Strawberry Chash Poddhoti**:\n\n'
            '• **Upjukto Somoy**: October theke November er majhamajhi chara laganor shera somoy.\n'
            '• **Bed o Mulching**: Uchu bed kore kalo polythene mulching dile fol poche na ebong mati bheja thake.\n'
            '• **Valo Jat**: BARI Strawberry-1, RABI Strawberry-1, Sweet Charlie, Festival.';
      }
      if (q.contains('pepe') || q.contains('papaya')) {
        return '🍈 **Pepe Chash o Rog Domon**:\n\n'
            '• **Valo Jat**: Red Lady (Taiwan Hybrid), Shahi, Kashimpuri.\n'
            '• **Jomi Toiri**: Uchu bed kore pani ber howar nala rakhun (goray pani jomle pepe gach more jay).\n'
            '• **Rog Domon**: Ringspot virus chhorale **Admire 200 SL** (0.5 ml/liter) spray korun ebong akranto gach tule felun.';
      }
      if (q.contains('mushroom')) {
        return '🍄 **Mushroom Chash Poddhoti**:\n\n'
            '• **Jonopriyo Jat**: Oyster (Jhinuk) Mushroom — ghorei shohoje chash kora jay.\n'
            '• **Poribesh**: Alo-batash jukto shatshate ghor (80-90% ardrota) o 22-28°C tapmatra.\n'
            '• **Folon**: Packet katar 7-10 diner moddhei prothom mushroom pawa jay.';
      }
      if (q.contains('biofloc') || q.contains('mach')) {
        return '🐟 **Biofloc Mach Chash Poddhoti**:\n\n'
            '• **Mul Niti**: Probiotic bacteria diye ammonia niyontron o macher khabar toiri.\n'
            '• **Upjukto Mach**: Shing, Magur, Telapiya, Pabda, Koi.\n'
            '• **Koroniyo**: 24 ghonta oxygen supply (DO > 5 ppm), C:N ratio 12:1 rakha ebong floc 15-25 ml/L bojay rakha.';
      }
      if ((q.contains('dhan') || q.contains('rice')) && isCultivationIntent && !isDiseaseIntent) {
        return '🌾 **Dhan Chash Poddhoti (Bangladesh)**:\n\n'
            '• **Moushum o Jat**: Boro (BRRI Dhan-28, 29, 89), Aman (BRRI Dhan-49, 87), Aus (BRRI Dhan-48).\n'
            '• **Bijtola o Ropon**: Bij 24 ghonta bhijiye 48 ghonta jaag diye bijtolay felun. 25-35 din boyoshi chara 20x20 cm durotte ropon korun.\n'
            '• **Sar Matra (1 Bigha)**: Urea 35-40 kg (3 kistite), TSP 15-18 kg, MoP 18-20 kg, Gypsum 10 kg, Zinc 1.5 kg.\n'
            '• **Pani Bebosthapona**: Jomite 2-5 cm pani rakhun ebong dhan katar 10-15 din age pani shukiye felun.\n'
            '• **Dhan Kata**: Shisher 80% dhan shonali rong hole kete felun.';
      }
      if (q.contains('blast') || ((q.contains('dhan') || q.contains('rice')) && isDiseaseIntent)) {
        return '🌾 **Dhaner Blast Rog Domon o Oushudh**:\n\n'
            '• **Lokkhon**: Patay chokher moto badami dag hoy ebong shisher gora poche jay.\n'
            '• **Oshudh o Matra**: **Nativo 75 WG** (0.6 g/liter) othoba **Trooper 75 WP** (1 g/liter) othoba **Amistar Top** (1 ml/liter) bikele spray korun.\n'
            '• **Koroniyo**: Urea sar deya bondho rakhun ebong bigha proti 5 kg Potash (MoP) sar din.';
      }
      if (q.contains('alu') || q.contains('dhosa') || q.contains('dosa') || q.contains('blight') || q.contains('potato')) {
        return '🥔 **Alur Nabi Dhosa (Late Blight) Domon**:\n\n'
            '• **Lokkhon**: Kuyasha o shiter moddhe patar kinaray bheja jolchhap dag hoye druto jholshe jay.\n'
            '• **Protirodh Spray**: **Dithane M-45** (2 g/liter) 5-7 din por por spray korun.\n'
            '• **Akranto Hole**: **Secure 600 WG** (1.5 g/liter) ba **Melody Duo** (2 g/liter) spray korun ebong kuyashar dine sech bondho rakhun.';
      }
      if (q.contains('sar') || q.contains('urea') || q.contains('tsp') || q.contains('potash') || q.contains('bigha') || q.contains('hishab')) {
        return '⚖️ **1 Bigha (33 Shotok) Ufshi Dhaner Sushom Sar Matra**:\n\n'
            '• **Urea**: 35 - 40 kg (3 kistite dite hobe).\n'
            '• **TSP / DAP**: 15 - 18 kg (shesh chashe).\n'
            '• **MoP (Potash)**: 18 - 20 kg (ordhek shesh chashe, baki ordhek thor ashar somoy).\n'
            '• **Gypsum**: 10 - 12 kg, **Zinc**: 1.5 kg.';
      }
      if (q.contains('spray') || q.contains('bristi') || q.contains('abohawa') || q.contains('weather')) {
        return '🌦️ **Balainashok Spray Korar Shothik Somoy**:\n\n'
            '• **Shera Somoy**: Shokale shishir shukale othoba bikele (3:30 PM er por) batash kom thakle spray korun.\n'
            '• **Bristi Sotorkota**: Agami 3-4 ghontay bristi howar sombhobona thakle spray korben na.\n'
            '• **Nirapotta**: Spray korar somoy oboshoy mask o gloves bebohar korun.';
      }
      if (q.contains('kemon') || q.contains('ke tumi') || q.contains('salam') || q.contains('assalamu') || q.contains('hello') || q.contains('hi ') || q == 'hi' || q.contains('banglish')) {
        return 'Assalamu Alaikum! Ami bhalo achi, ami apnar **"Krishi Doctor"** (Krishi Bondhu) shohokari! 🌱\n\n'
            'Apni **English**, **Bangla**, ba **Banglish** — jevabe khushi proshno korte paren, ami shei bhashatei uttor dibo:\n'
            '🌾 **Fosoler Rog o Oshudh**: Dhan, Alu, Tometo, Morich, Begun, Mango ittyadi.\n'
            '🧪 **Sarer Hishab**: 1 Bigha ba shotok jomite koto kg Urea, TSP, Potash lagbe.\n'
            '🌦️ **Abohawa o Spray Poramorsho**: Kokhon spray kora nirapod.\n\n'
            'Apnar kon fosol ba ki somoshya niye jante chan?';
      }
    } else {
      // BANGLA MATCHES
      if (q.contains('ড্রাগন') || q.contains('dragon')) {
        return '🐉 **ড্রাগন ফল চাষ পদ্ধতি ও পরিচর্যা**:\n\n'
            '• **মাটি ও জমি**: উঁচু ও রৌদ্রোজ্জ্বল দোআঁশ বা বেলে-দোআঁশ মাটি (pH ৬.০ - ৭.০)। জমিতে পানি নিষ্কাশনের ভালো ব্যবস্থা থাকতে হবে।\n'
            '• **পিলার ও কাঠামো**: সিমেন্টের খুঁটি বা আরসিসি পিলার (উচ্চতা ৫-৬ ফুট) বসিয়ে মাথায় মোটর টায়ার বা রিং স্থাপন করুন।\n'
            '• **রোপণ**: প্রতি পিলারের চারপাশে ৪টি করে পরিপক্ক কাটিং রোপণ করুন। পিলার দূরত্ব: ৩ মিটার x ৩ মিটার।\n'
            '• **খুঁটি প্রতি সার মাত্রা**: ২০ কেজি পচা গোবর সার, ৫০০ গ্রাম টিএসপি, ৫০০ গ্রাম পটাশ, ৩০০ গ্রাম ইউরিয়া, ১০০ গ্রাম জিপসাম ও ২০ গ্রাম দস্তা।\n'
            '• **ফল সংগ্রহ**: এপ্রিল-মে থেকে ফুল আসা শুরু হয় এবং ফুল ফোটার ৩০-৩৫ দিনের মধ্যে পাকা ফল সংগ্রহ করা যায়।';
      }
      if (q.contains('স্ট্রবেরি') || q.contains('strawberry')) {
        return '🍓 **স্ট্রবেরি চাষ পদ্ধতি**:\n\n'
            '• **উপযুক্ত সময়**: অক্টোবর থেকে নভেম্বর মাসের মাঝামাঝি চারা রোপণের সেরা সময়।\n'
            '• **বেড ও মালচিং**: উঁচু বেড তৈরি করে কালো পলিথিন মালচিং ব্যবহার করলে ফল পচে না এবং মাটি আর্দ্র থাকে।\n'
            '• **উন্নত জাত**: বারি স্ট্রবেরি-১, রাবি স্ট্রবেরি-১, সুইট চার্লি, ফেস্টিভ্যাল।';
      }
      if (q.contains('মাশরুম') || q.contains('mushroom')) {
        return '🍄 **মাশরুম চাষ পদ্ধতি**:\n\n'
            '• **জনপ্রিয় জাত**: ঝিনুক মাশরুম (Oyster Mushroom) যা খড়ের স্পন প্যাকেট দিয়ে ঘরেই সহজে চাষ করা যায়।\n'
            '• **পরিবেশ**: আলো-বাতাসযুক্ত স্যাঁতসেঁতে ঘর (৮০-৯০% আর্দ্রতা) এবং ২২-২৮° সেলসিয়াস তাপমাত্রা।\n'
            '• **ফলন**: প্যাকেট কাটার ৭-১০ দিনের মধ্যে প্রথমবার মাশরুম পাওয়া যায়।';
      }
      if (q.contains('বায়োফ্লক') || q.contains('মাছ') || q.contains('biofloc')) {
        return '🐟 **বায়োফ্লক মাছ চাষ পদ্ধতি**:\n\n'
            '• **মূল নীতি**: উপকারী প্রোবায়োটিক ব্যাকটেরিয়া দিয়ে অ্যামোনিয়া নিয়ন্ত্রণ এবং প্রোটিনসমৃদ্ধ জৈব খাদ্য তৈরি।\n'
            '• **উপযুক্ত মাছ**: শিং, মাগুর, তেলাপিয়া, পাবদা, কৈ।\n'
            '• **করণীয়**: সার্বক্ষণিক বাতাস সরবরাহ (Oxygen > 5 ppm), সি:এন রেশিও ১২:১ রাখা এবং ফ্লকের ঘনত্ব ১৫-২৫ মিলি/লিটার বজায় রাখা।';
      }
      if (q.contains('ধান') && isCultivationIntent && !isDiseaseIntent) {
        return '🌾 **ধান চাষ পদ্ধতি (বাংলাদেশ)**:\n\n'
            '• **মৌসুম ও উন্নত জাত**: বোরো (ব্রি ধান-২৮, ২৯, ৮৯), আমন (ব্রি ধান-৪৯, ৮৭), আউশ (ব্রি ধান-৪৮)।\n'
            '• **বীজতলা ও চারা রোপণ**: বীজ ২৪ ঘণ্টা ভিজিয়ে ৪৮ ঘণ্টা জাগ দিয়ে বীজতলায় বপন করুন। ২৫–৩৫ দিন বয়সী চারা ২০×২০ সেমি দূরত্বে রোপণ করুন।\n'
            '• **সুষম সার (প্রতি বিঘা)**: ইউরিয়া ৩৫–৪০ কেজি (৩ কিস্তিতে), টিএসপি ১৫–১৮ কেজি, পটাশ ১৮–২০ কেজি, জিপসাম ১০ কেজি ও দস্তা ১.৫ কেজি।\n'
            '• **সেচ ব্যবস্থাপনা**: চারা রোপণ থেকে দানা শক্ত হওয়া পর্যন্ত ২–৫ সেমি পানি রাখুন এবং কাটার ১০–১৫ দিন আগে পানি শুকিয়ে দিন।\n'
            '• **ফসল সংগ্রহ**: শীষের ৮০% ধান সোনালি রঙের হলে কেটে ফেলুন।';
      }
      if (q.contains('ব্লাস্ট') || q.contains('blast') || (q.contains('ধান') && isDiseaseIntent)) {
        return '🌾 **ধানের ব্লাস্ট রোগ (Rice Blast) দমন**:\n\n'
            '• **লক্ষণ**: পাতায় চোখের আকৃতির বাদামী দাগ, শীষের গোড়া পচে যাওয়া।\n'
            '• **ওষুধ ও মাত্রা**: **ন্যাটিভো ৭৫ ডব্লিউজি** (০.৬ গ্রাম/লিটার) অথবা **ট্রুপার ৭৫ ডব্লিউপি** (১ গ্রাম/লিটার) বিকেলে স্প্রে করুন।\n'
            '• ইউরিয়ার উপরিপ্রয়োগ বন্ধ রাখুন এবং বিঘাপ্রতি ৫ কেজি পটাশ (MoP) সার দিন।';
      }
      if (q.contains('আলু') || q.contains('ধসা') || q.contains('blight')) {
        return '🥔 **আলুর নাবি ধসা রোগ (Late Blight) ব্যবস্থাপনা**:\n\n'
            '• **লক্ষণ**: কুয়াশাচ্ছন্ন আবহাওয়ায় পাতার কিনারায় ভেজা জলছাপ দাগ হয়ে দ্রুত ঝলসে পুড়ে যায়।\n'
            '• **ওষুধ**: **সিকিউর ৬০০ ডব্লিউজি** (১.৫ গ্রাম/লিটার) অথবা **মেলোডি ডুও** (২ গ্রাম/লিটার) অথবা **ডায়থেন এম-৪৫** (২ গ্রাম/লিটার)।\n'
            '• কুয়াশার দিনে জমিতে সেচ বন্ধ রাখুন।';
      }
      if (q.contains('সার') || q.contains('ইউরিয়া') || q.contains('হিসাব')) {
        return '⚖️ **১ বিঘা (৩৩ শতক) উফশী ধানের সুষম সার মাত্রা**:\n\n'
            '• ইউরিয়া: ৩৫-৪০ কেজি (৩ কিস্তিতে)\n'
            '• টিএসপি: ১৫-১৮ কেজি (শেষ চাষে)\n'
            '• পটাশ: ১৮-২০ কেজি (অর্ধেক শেষ চাষে, বাকি অর্ধেক থোড় আসার সময়)\n'
            '• জিপসাম: ১০-১২ কেজি, দস্তা: ১.৫ কেজি।';
      }
      if (q.contains('কেমন') || q.contains('কে তুমি') || q.contains('হাই') || q.contains('হ্যালো') || q.contains('সালাম')) {
        return 'আসসালামু আলাইকুম! আমি আপনার **"কৃষি ডাক্তার"** সহকারী।\n\n'
            'আমি আপনাকে বাংলা, English ও বাংলিশ ভাষায় যেকোনো ফসল, রোগবালাই, সার ও বালাইনাশক সম্পর্কে তথ্য দিতে পারি। আপনার কী জানতে চান?';
      }
    }

    return null; // No static match -> trigger live generative search
  }
}
