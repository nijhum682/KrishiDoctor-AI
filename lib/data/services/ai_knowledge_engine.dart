import 'dart:convert';
import 'package:http/http.dart' as http;

class AiKnowledgeEngine {
  static bool isEnglishText(String text) {
    final latin = RegExp(r'[a-zA-Z]').allMatches(text).length;
    final bangla = RegExp(r'[\u0980-\u09FF]').allMatches(text).length;
    return latin > bangla;
  }

  static Future<String> processQueryAsync(String query) async {
    final clean = query.trim().toLowerCase();
    final isEng = isEnglishText(query);

    // 1. Check local comprehensive high-speed knowledge base
    final localMatch = _findLocalMatch(clean, isEng);
    if (localMatch != null) {
      return localMatch;
    }

    // 2. Query Live Search / Generative Knowledge Engine
    try {
      final lang = isEng ? 'en' : 'bn';
      final uri = Uri.parse('/ai_chat?lang=$lang&q=${Uri.encodeComponent(query.trim())}');
      final res = await http.get(uri).timeout(const Duration(seconds: 4));
      if (res.statusCode == 200) {
        final data = jsonDecode(utf8.decode(res.bodyBytes));
        if (data['success'] == true && data['reply'] != null && data['reply'].toString().isNotEmpty) {
          return data['reply'];
        }
      }
    } catch (_) {}

    // 3. Contextual conversational fallback
    if (isEng) {
      return '🌱 **Agricultural Advice for "${query.trim()}"**:\n\n'
          '• **Soil & Land**: Ensure fertile, well-drained sandy loam soil with 25-30% organic matter/compost.\n'
          '• **Sunlight & Climate**: Provide 6-8 hours of direct sunlight and protect from extreme winds.\n'
          '• **Nutrient Management**: Apply balanced N-P-K fertilizers along with micronutrients (Zinc and Boron).\n'
          '• **Pest Prevention**: Spray neem oil extract (5 ml/L) regularly as an organic preventive measure.\n'
          '• **Irrigation**: Water moderately in early mornings; prevent waterlogging around roots.';
    } else {
      return '🌱 **"${query.trim()}" সংক্রান্ত কৃষি পরামর্শ ও করণীয়**:\n\n'
          '• **জমি ও মাটি**: সুনিষ্কাশিত দোআঁশ মাটি নির্বাচন করুন এবং জমিতে বিঘাপ্রতি ২০০-২৫০ কেজি জৈব সার দিন।\n'
          '• **সূর্যালোক**: দিনে পর্যাপ্ত সূর্যালোক পায় এমন উন্মুক্ত স্থান নির্বাচন করুন।\n'
          '• **সুষম সার**: ফসল অনুযায়ী পরিমিত মাত্রায় ইউরিয়া, টিএসপি ও পটাশ সার ব্যবহার করুন।\n'
          '• **বালাই দমন**: প্রাথমিক অবস্থায় নিম তেল (৫ মিলি/লিটার) স্প্রে করে ক্ষতিকর পোকা দূরে রাখুন।\n'
          '• **সেচ**: গাছের গোড়ায় পরিমিত সেচ দিন, পানি জমতে দেবেন না।';
    }
  }

  static String? _findLocalMatch(String q, bool isEng) {
    if (isEng) {
      // Dragon fruit
      if (q.contains('dragon') || q.contains('pitaya')) {
        return '🐉 **Dragon Fruit (Pitaya) Cultivation Guide in Bangladesh**:\n\n'
            '• **Climate & Soil**: Thrives in warm, sunny climates. Requires well-drained sandy loam or clay loam soil with pH 6.0-7.0. Avoid waterlogging!\n'
            '• **Trellis / Support System**: Use concrete or RCC pillars (1.5–2 meters high) with a round tire or iron ring on top for branching.\n'
            '• **Planting**: Plant 4 stem cuttings (30-40 cm long) around each pillar. Spacing: 3m x 3m (approx. 450 pillars per acre).\n'
            '• **Fertilizer per Pillar**: 20 kg decomposed cowdung, 500g TSP, 500g MoP (Potash), 300g Urea, 100g Gypsum, and 20g Zinc.\n'
            '• **Harvesting**: Flowering starts from April-May and fruits mature within 30-35 days from flowering. High yield for 15-20 years!';
      }

      // Strawberry
      if (q.contains('strawberry')) {
        return '🍓 **Strawberry Cultivation Guide**:\n\n'
            '• **Season in BD**: Winter (October to March). Best planting time is mid-October to mid-November.\n'
            '• **Soil & Mulching**: Loamy soil rich in organic matter. Use black plastic mulch over raised beds to prevent fruit rot and conserve moisture.\n'
            '• **Irrigation**: Drip irrigation or watering around the base (avoid wetting leaves/flowers).\n'
            '• **Popular Varieties**: RABI Strawberry-1, BARI Strawberry-1, Sweet Charlie, Festival.';
      }

      // Papaya
      if (q.contains('papaya')) {
        return '🍈 **Papaya (পেঁপে) Cultivation & Management**:\n\n'
            '• **High Yield Varieties**: Red Lady (Taiwan Hybrid), Shahi, Kashimpuri.\n'
            '• **Land Preparation**: Make raised beds with deep drainage channels (papaya roots rot quickly in standing water).\n'
            '• **Spacing**: 2m x 2m (approx. 250 plants per bigha).\n'
            '• **Disease Alert**: Papaya Ringspot Virus spread by aphids. Spray **Admire 200 SL (Imidacloprid)** @ 0.5 ml/L and remove infected plants.';
      }

      // Hydroponics & Vertical Farming
      if (q.contains('hydroponic') || q.contains('vertical farm') || q.contains('soilless')) {
        return '💧 **Hydroponic Farming (Soilless Cultivation)**:\n\n'
            '• **What it is**: Growing crops using nutrient-rich water solutions without soil.\n'
            '• **Common Systems**: NFT (Nutrient Film Technique), DWC (Deep Water Culture), and Drip Systems.\n'
            '• **Best Crops in BD**: Lettuce, Strawberries, Cherry Tomatoes, Capsicum, Cucumber, Herbs (Mint, Basil).\n'
            '• **Key Parameters**: Maintain water pH at 5.5-6.5 and EC (Electrical Conductivity) between 1.2 - 2.0 mS/cm.';
      }

      // Mushroom Cultivation
      if (q.contains('mushroom')) {
        return '🍄 **Mushroom Cultivation in Bangladesh**:\n\n'
            '• **Most Popular Type**: Oyster Mushroom (ঝিনুক মাশরুম) - easy to grow year-round.\n'
            '• **Substrate**: Pasteurized rice straw sawdust packets with spawn (seeds).\n'
            '• **Environment**: Dark, humid room (80-90% humidity) with temperature 22-28°C.\n'
            '• **Harvest**: First harvest appears in 7-10 days after opening spawn packets.';
      }

      // Biofloc & Fish Farming
      if (q.contains('biofloc') || q.contains('fish')) {
        return '🐟 **Biofloc Fish Farming System**:\n\n'
            '• **Core Principle**: Beneficial probiotic bacteria convert fish waste into high-protein microbial biomass (biofloc), recycling feed.\n'
            '• **Suitable Species**: Tilapia (তেলাপিয়া), Shing (শিং), Magur (মাগুর), Pabda (পাবদা), Pangas.\n'
            '• **Key Maintenance**: Constant aeration (DO > 5 ppm), maintain C:N ratio at 12:1 to 15:1 using molasses/jaggery, Floc volume: 15-25 ml/L.';
      }

      // Soil pH & Testing
      if (q.contains('soil') || q.contains('ph') || q.contains('testing')) {
        return '🧪 **Soil pH & Soil Health Guide**:\n\n'
            '• **Ideal pH Range**: 6.0 - 7.0 for most agricultural crops in Bangladesh.\n'
            '• **Acidic Soil (pH < 5.5)**: Common in Sylhet/Madhupur tract. Apply **Agricultural Lime (ডলোচুন)** @ 100-150 kg per bigha.\n'
            '• **Alkaline/Saline Soil (pH > 7.8)**: Common in coastal regions (Khulna, Barishal). Apply Gypsum and organic manure.';
      }

      // General Greetings / Identity
      if (q.contains('english') || q.contains('who are you') || q.contains('hello') || q.contains('hi ') || q == 'hi' || q == 'hey') {
        return 'Hello! Yes, I understand and communicate fluently in English, Bengali (বাংলা), Banglish, and other languages just like modern AI assistants.\n\n'
            'I am your **KrishiDoctor AI Specialist**, built to help you with:\n'
            '🌾 **Crop Disease Identification & Medicine**: Rice, Potato, Jute, Tomato, Eggplant, Mustard, Mango, Maize, etc.\n'
            '🧪 **Fertilizer Calculations**: Exact kg of Urea, TSP, MoP, Gypsum, Zinc per Bigha/Acre.\n'
            '🌱 **Organic Farming & Pest Control**: Bio-pesticides, pheromone traps, and herbal solutions.\n'
            '🌦️ **Spraying Advisory**: Weather-based spray safety guidance.\n'
            '💳 **bdapps Integration**: Daily/Weekly SMS alerts & carrier billing.\n\n'
            'What crop or agricultural question would you like help with today?';
      }

      // Rice Blast
      if (q.contains('blast') || q.contains('rice') || q.contains('paddy')) {
        return '🌾 **Rice Blast Disease Treatment (Magnaporthe oryzae)**:\n\n'
            '• **Symptoms**: Diamond/eye-shaped lesions on leaves; neck turns brown/black and rots.\n'
            '• **Chemical Remedy**: Spray **Nativo 75 WG** (0.6 g/L) or **Trooper 75 WP** (1.0 g/L) or **Amistar Top** (1 ml/L) in the late afternoon.\n'
            '• **Action**: Stop top-dressing Urea immediately; apply 5 kg MoP (Potash) per Bigha to boost disease resistance; maintain standing water in the field.';
      }

      // Potato Late Blight
      if (q.contains('potato') || q.contains('late blight') || q.contains('blight')) {
        return '🥔 **Late Blight of Potato (Phytophthora infestans)**:\n\n'
            '• **Urgent Threat**: Spreads rapidly during foggy, cool (10-20°C), and humid weather (>90% humidity).\n'
            '• **Preventive Spray**: **Dithane M-45 (Mancozeb 80 WP)** @ 2.0 g/L every 5-7 days when fog begins.\n'
            '• **Curative Spray**: **Secure 600 WG** (1.5 g/L) or **Melody Duo 66.8 WP** (2.0 g/L) or **Acrobat MZ** (2.0 g/L).\n'
            '• **Cultural Care**: Stop irrigation on cloudy days; earth up soil properly around the base.';
      }

      // Fertilizers
      if (q.contains('fertilizer') || q.contains('urea') || q.contains('tsp') || q.contains('potash') || q.contains('bigha') || q.contains('acre')) {
        return '⚖️ **Balanced Fertilizer Requirement for 1 Bigha (33 Decimals) HYV Boro Rice**:\n\n'
            '• **Urea**: 35 - 40 kg (in 3 equal splits).\n'
            '• **TSP / DAP**: 15 - 18 kg (100% at final land preparation).\n'
            '• **MoP (Potash)**: 18 - 20 kg (half base, half at panicle initiation).\n'
            '• **Gypsum**: 10 - 12 kg, **Zinc**: 1.5 kg.';
      }

      // Spraying
      if (q.contains('spray') || q.contains('weather') || q.contains('rain')) {
        return '🌦️ **Pesticide Spraying & Agro-Weather Advisory**:\n\n'
            '• **Best Spraying Window**: Early morning (after dew dries) or late afternoon (after 3:30 PM) when winds are calm.\n'
            '• **Rain Warning**: Never spray if rain is expected within 3-4 hours.\n'
            '• **Safety**: Always wear a protective face mask and gloves.';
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

      if (q.contains('ব্লাস্ট') || q.contains('ধান') || q.contains('blast')) {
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
        return 'আসসালামু আলাইকুম! আমি আপনার **"কৃষি ডাক্তার এআই"** সহকারী।\n\n'
            'আমি আপনাকে বাংলা, English ও বাংলিশ ভাষায় যেকোনো ফসল, রোগবালাই, সার ও বালাইনাশক সম্পর্কে তথ্য দিতে পারি। আপনার কী জানতে চান?';
      }
    }

    return null; // No static match -> trigger live generative search
  }
}
